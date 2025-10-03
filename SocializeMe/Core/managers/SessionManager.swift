//
//  SessionManager.swift
//  SocializeMe
//
//  Created by Hunter Freas on 03.10.25.
//

//import Combine
//import Foundation
//
//protocol SessionDataSource: AnyObject {
//    /// If new user sent by nil, that means we have to get a new user data by calling `findCurrentPortalUser`
//    func clean()
//    var token: String? { get }
//}
//
//final class SessionManager: SessionDataSource {
//    
//    static let shared = SessionManager()
//    private var cancelBag: Set<AnyCancellable> = .init()
//    
//    var accessType: Published<UserAccessType?>.Publisher {
//        $_accessType
//    }
//    
//    /// User authentication token
//    var token: String? {
//        guard let token: String = keychainStorage.getToken() else {
//            AppLogger.log(tag: .error, "Token was not found")
//            return nil
//        }
//        
//        AppLogger.log(tag: .debug, "Token requested: \(token)")
//        return token
//    }
//    
//    var keychainStorage: KeychainLocalDS
//    var localDefaultsStorage: LocalDefaultsStorage
//    var remoteUserPortal: PortalUserRemoteDS
//    
//    /// To store the current loaded user
//    var user: PortalUserFragment?
//    
//    /// Private publshed to trigger the changes with it
//    @Published private var _accessType: UserAccessType?
//    
//    init(keychainStorage: KeychainLocalDS           = KeychainLocalDSImpl(),
//         localDefaultsStorage: LocalDefaultsStorage = LocalDefaultsStorageImpl(),
//         remoteUserPortal: PortalUserRemoteDS       = PortalUserRemoteDSImpl()) {
//        self.keychainStorage      = keychainStorage
//        self.localDefaultsStorage = localDefaultsStorage
//        self.remoteUserPortal     = remoteUserPortal
//        
//        NotificationCenter.default.publisher(for: .needsToVerifySession)
//            .sink {[weak self] _ in
//                Task {[weak self] in
//                    await self?.verifySession()
//                }
//            }
//            .store(in: &cancelBag)
//    }
//    
//    // MARK: - Token cache handling
//    /// Updates the token in the persistent store
//    func persistToken(_ token: String) {
//        AppLogger.log(tag: .debug, "Save token to persistent storage: \(token)")
//        keychainStorage.storeToken(token)
//    }
//    
//    /// Clean the token
//    func clean() {
//        AppLogger.log(tag: .debug, "Cleaning token")
//        user = nil
//        keychainStorage.deleteToken()
//    }
//    
//    func continueAsGuest() {
//        _accessType = .guest
//    }
//    
//    // MARK: - Verify Session
//    func verifySession() async {
//        guard let token, !token.isEmpty else {
//            resetToLoginState()
//            return
//        }
//        
//        do {
//            /// Attempt to load account data
//            user = try await remoteUserPortal.findCurrentPortalUser(ignoreCache: true)
//            // displays the initial verification sheet if needed
//            let shouldShowEmailVerification = localDefaultsStorage.get(Constants.App.showInitialAccountVerificationPopUp) as? Bool
//            if let verified = user?.verified,
//               !verified,
//               shouldShowEmailVerification == true {
//                _accessType = .authorized(emailVerificationRequired: true)
//            } else {
//                _accessType = .authorized(emailVerificationRequired: false)
//                handlePostSessionTasks()
//            }
//        } catch let error {
//            handleSessionError(error)
//        }
//    }
//    
//    // MARK: - Private Methods
//    private func resetToLoginState() {
//        _accessType = .unauthorized
//    }
//    
//    private func handleSessionError(_ error: Error) {
//        guard let appError = error as? AuthError else { return }
//        
//        switch appError {
//        case .incorrectToken:
//            resetToLoginState()
//            clean()
//        case .loginFailed:
//            _accessType = .unauthorized
//        default:
//            break
//        }
//    }
//    
//    private func handlePostSessionTasks() {
//        // TODO: here we can handle sending fcm tokens or anything that has to be done after verifying session
//    }
//}
