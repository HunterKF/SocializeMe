//
//  NavigationManager 2.swift
//  SocializeMe
//
//  Created by Hunter Freas on 03.10.25.
//


//import Combine
//import SwiftUI
//
//@MainActor
//class NavigationManager: ObservableObject {
//    
//    /// Those `private` variable is here to cast the current destination to it's type
//    /// as we're listening to the type of the `Hashable` destination there in the views
//    /// so we have to store the destination with it's type in our variable here and it'll be passed to the view their with it's type automatically
//    /// This way is implemented specially for the iOS versions before iOS 18
//    
//    @Published var homePath = NavigationPath()
//    @Published private var homeDestination: HomeDestination?
//    
//    @Published var appointmentsPath = NavigationPath()
//    @Published private var appointmentsDestination: AppointmentsDestination?
//    
//    @Published var chatPath = NavigationPath()
//    @Published private var chatDestination: ChatDestination?
//    
//    @Published var onboardingPath = NavigationPath()
//    @Published private var onboardingDestination: OnboardingDestination?
//    
//    @Published var selectedTab: Tab = .home {
//        didSet {
//            handleRootNavigation(for: selectedTab)
//        }
//    }
//    
//    @Published var presentedAlert: AppErrorAlertType?
//    // For handling full-screen modals
//    @Published var fullScreenModal: FullScreenModalType?
//    // For handling main bottom sheets that appeared all across the app context
//    @Published var mainBottomSheet: MainAppBottomSheetType?
//    // Published variable that handles if the app stills in loading state or we have to open the main/login page
//    @Published private(set) var appPageType: MainAppPage = .splash
//    
//    private var cancelBag: Set<AnyCancellable> = .init()
//    private var recentlySelectedTab: Tab?
//    private var sessionManager: SessionDataSource
//    
//    init(sessionDataSource: SessionDataSource = SessionManager.shared) {
//        self.sessionManager = sessionDataSource
//        subscribeToAccessMode()
//        handleAppEntryFlow()
//    }
//    
//    private func subscribeToAccessMode() {
//        sessionManager.accessType
//            .removeDuplicates(by: {$0 == $1})
//            .receive(on: RunLoop.main)
//            .sink {[weak self] accessMode in
//                guard let accessMode else {
//                    if self?.appPageType != .splash {
//                        self?.appPageType = .splash
//                    }
//                    return
//                }
//                switch accessMode {
//                case .authorized(let isEmailVerificationRequired):
//                    withAnimation {
//                        self?.appPageType = .main
//                    }
//                    if isEmailVerificationRequired {
//                        self?.fullScreenModal = .emailVerification
//                    }
//                case .guest:
//                    self?.dismissFullScreen()
//                    withAnimation {
//                        self?.appPageType = .main
//                    }
//                    
//                case .unauthorized:
//                    if self?.appPageType != .onboarding {
//                        withAnimation {
//                            self?.appPageType = .onboarding
//                        }
//                    }
//                }
//            }
//            .store(in: &cancelBag)
//    }
//    
//    func handleAppEntryFlow() {
//        Task { [weak self] in
//            guard let self else {
//                return
//            }
//            if fullScreenModal == nil {
//                await sessionManager.verifySession()
//            }
//            /// Wait for one second before presenting the bottom sheet
//            try? await Task.sleep(for: .seconds(1.0))
//            presentBottomSheetIfNeeded()
//        }
//    }
//    
//    /// This function is being called when the application opened and still in the splash screen
//    private func retryGettingCachedSessionIfNeeded() {
//        guard appPageType == .splash else {
//            return
//        }
//        Task {[weak self] in
//            try? await Task.sleep(for: .seconds(3.0))
//            if self?.appPageType == .splash && self?.fullScreenModal == nil {
//                await self?.sessionManager.verifySession()
//            }
//        }
//    }
//    
//    func appDidEnterBackground() {
//
//    }
//    
//    func appDidBecomeActive() {
//        if appPageType == .splash {
//            retryGettingCachedSessionIfNeeded()
//        } else {
//            updateSessionIfNeeded()
//            presentBottomSheetIfNeeded()
//        }
//    }
//    
//    /// This function is created to handle the flow if we have bottom sheets that appears when the application returned from background
//    /// So, here we can call our api (if found) and present the bottom sheet according to the presentation logic
//    func presentBottomSheetIfNeeded(bottomSheet: MainAppBottomSheetType? = nil) {
//        
//    }
//    
//    func continueAsGuest() {
//        sessionManager.continueAsGuest()
//    }
//    
//    func logout() {
//        popToRoot(in: &homePath)
//        sessionManager.clean()
//    }
//
//    private func updateSessionIfNeeded() {
//        /// Here we can check if there's any change in the session, for example a new session received. So, we have to re-call `handleAppEntryFlow()`
//    }
//    
//    // MARK: - Navigation Logic
//    func navigateToHome(_ destination: HomeDestination?) {
//        if selectedTab != .home {
//            selectedTab = .home
//        }
//        
//        if let destination {
//            homePath.append(destination)
//            homeDestination = destination
//        } else {
//            popToRoot(in: &homePath)
//        }
//    }
//    
//    func navigateToAppointments(_ destination: AppointmentsDestination?) {
//        if selectedTab != .appointments {
//            selectedTab = .appointments
//        }
//        
//        if let destination {
//            appointmentsPath.append(destination)
//            appointmentsDestination = destination
//        } else {
//            popToRoot(in: &appointmentsPath)
//        }
//    }
//    
//    func navigateToChat(_ destination: ChatDestination?) {
//        if selectedTab != .chat {
//            selectedTab = .chat
//        }
//        
//        if let destination {
//            chatPath.append(destination)
//            chatDestination = destination
//        } else {
//            popToRoot(in: &chatPath)
//        }
//    }
//    
//    func navigateToOnboarding(_ destination: OnboardingDestination?) {
//        if let destination {
//            onboardingPath.append(destination)
//            onboardingDestination = destination
//        } else {
//            popToRoot(in: &onboardingPath)
//        }
//    }
//    
//    // MARK: - Full-Screen Modal Presentation
//    func presentFullScreen(_ modal: FullScreenModalType) {
//        /// if it's new modal and there's already one presented before, dismiss current opened fullscreen modal, then open the new one
//        if let fullScreenModal, modal != fullScreenModal {
//            dismissFullScreen()
//            self.fullScreenModal = modal
//        } else if fullScreenModal == nil {
//            fullScreenModal = modal
//        }
//    }
//    
//    func dismissFullScreen() {
//        fullScreenModal = nil
//    }
//    
//    func dismissBottomSheet() async {
//        mainBottomSheet = nil
//        /// 0.6 second just to let the animation of hiding the bottom sheet finishes
//        try? await Task.sleep(for: .seconds(0.6))
//    }
//    
//    // MARK: - Pop/Navigation Actions
//    func popToRoot(in path: inout NavigationPath) {
//        path.removeLast(path.count)
//    }
//    
//    func popBack() {
//        guard onboardingPath.isEmpty else {
//            removeLastOrDismiss(from: &onboardingPath)
//            return
//        }
//        switch selectedTab {
//        case .home:
//            removeLastOrDismiss(from: &homePath)
//        case .appointments:
//            removeLastOrDismiss(from: &appointmentsPath)
//        case .chat:
//            removeLastOrDismiss(from: &chatPath)
//        default:
//            AppLogger.log(tag: .error, "Unhandled selectedTab: \(selectedTab)")
//        }
//    }
//    
//    private func removeLastOrDismiss(from path: inout NavigationPath) {
//        guard !path.isEmpty else {
//            dismissFullScreen()
//            return
//        }
//        path.removeLast()
//    }
//    
//    func handleRootNavigation(for tab: Tab) {
//        guard recentlySelectedTab == tab else {
//            recentlySelectedTab = tab
//            return
//        }
//        switch tab {
//        case .home:
//            if homePath.isEmpty {
//                NotificationCenter.default.post(name: .scrollToTopInHome, object: nil)
//            } else {
//                popToRoot(in: &homePath)
//            }
//        case .appointments:
//            if appointmentsPath.isEmpty {
//                NotificationCenter.default.post(name: .scrollToTopInAppointments, object: nil)
//            } else {
//                popToRoot(in: &appointmentsPath)
//            }
//        case .chat:
//            if chatPath.isEmpty {
//                NotificationCenter.default.post(name: .scrollToTopInChat, object: nil)
//            } else {
//                popToRoot(in: &chatPath)
//            }
//        default:
//            AppLogger.log(tag: .error, "Unhandled selectedTab: \(selectedTab)")
//        }
//    }
//    
//    /// To handle versions before iOS 18, we have to do it this way
//    func navPathBinding(for tab: Tab? = nil, forOnboarding: Bool = false) -> Binding<NavigationPath>? {
//        guard !forOnboarding else {
//            return Binding(
//                get: { self.onboardingPath },
//                set: { newPath in self.onboardingPath = newPath }
//            )
//        }
//        switch tab {
//        case .home:
//            return Binding(
//                get: { self.homePath },
//                set: { newPath in self.homePath = newPath }
//            )
//        case .appointments:
//            return Binding(
//                get: { self.appointmentsPath },
//                set: { newPath in self.appointmentsPath = newPath }
//            )
//        case .chat:
//            return Binding(
//                get: { self.chatPath },
//                set: { newPath in self.chatPath = newPath }
//            )
//        default:
//            return nil
//        }
//    }
//}
