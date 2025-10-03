//
//  OnboardingModels.swift
//  SocializeMe
//
//  Created by Hunter Freas on 30.09.25.
//

import Foundation
import SwiftUI

enum QuestionType: Hashable, CaseIterable {
    case goals
    case socialActivity
    case socialLevel
    case hobbies
    case comfortZone
    case barriers
    case additionalInfo
}

enum GoalOptions: String, Codable, CaseIterable, Hashable, InputOptionConvertible {
    // goals
    case goalSmallTalk
    case goalMakeCasualFriends
    case goalImproveCurrentFriendships
    case goalImproveAssertiveness
}

enum SocialActivityOptions: String, Codable, CaseIterable, Hashable, InputOptionConvertible {
    case socialActivityFrequency
    case socialActivityColleagues
    case socialActivitySchoolFriends
    case socialActivityMeetup
    case socialActivityChurch
    case socialActivityLocalClub
    case socialActivityOnlineCommunity
    case socialActivityOther
}

enum SocialLevelOptions: String, Codable, CaseIterable, Hashable, InputOptionConvertible {
    case socialLevelIntroExtro // introvert vs extrovert
    case socialLevelDesiredCommitments // 1–5 per week
    case socialLevelAssertiveness // 1–10 scale
}

enum HobbyOptions: String, Codable, CaseIterable, Hashable, InputOptionConvertible {
    case hobbySports
    case hobbyMusic
    case hobbyArt
    case hobbyReading
    case hobbyGaming
    case hobbyCooking
    case hobbyTravel
    case hobbyFitness
    case hobbyVolunteering
    case hobbyOther
}

enum MoreAboutYouOptions: String, Codable, CaseIterable, Hashable, InputOptionConvertible {
    case moreAboutYouFreeText
}

enum ComfortZoneOptions: String, Codable, CaseIterable, Hashable, InputOptionConvertible {
    // scale 1–5 for how much the user wants to be pushed out of their comfort zone
    case comfortZone1 // very little push
    case comfortZone2
    case comfortZone3
    case comfortZone4
    case comfortZone5 // maximum push
}

enum BarrierOptions: String, Codable, CaseIterable, Hashable, InputOptionConvertible {
    case barrierTime
    case barrierConfidence
    case barrierOpportunities
    case barrierStartingConversations
    case barrierReachingOut
    case barrierMaintainingConversations
}
