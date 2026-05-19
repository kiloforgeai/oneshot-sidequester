import Foundation
import SwiftData

@Model
final class UserProfile {
    var id: UUID
    var username: String
    var avatarData: Data?
    var totalAura: Int
    var streakDays: Int
    var lastCompletionDate: Date?
    var joinDate: Date
    var bio: String

    init(
        id: UUID = UUID(),
        username: String = "wanderer",
        avatarData: Data? = nil,
        totalAura: Int = 0,
        streakDays: Int = 0,
        lastCompletionDate: Date? = nil,
        joinDate: Date = .now,
        bio: String = "On a quest for lore."
    ) {
        self.id = id
        self.username = username
        self.avatarData = avatarData
        self.totalAura = totalAura
        self.streakDays = streakDays
        self.lastCompletionDate = lastCompletionDate
        self.joinDate = joinDate
        self.bio = bio
    }
}

@Model
final class QuestCompletion {
    var id: UUID
    var questId: String
    var questTitle: String
    var photoData: Data?
    var validatedAt: Date
    var verdict: String
    var auraEarned: Int
    var success: Bool

    init(
        id: UUID = UUID(),
        questId: String,
        questTitle: String,
        photoData: Data? = nil,
        validatedAt: Date = .now,
        verdict: String,
        auraEarned: Int,
        success: Bool
    ) {
        self.id = id
        self.questId = questId
        self.questTitle = questTitle
        self.photoData = photoData
        self.validatedAt = validatedAt
        self.verdict = verdict
        self.auraEarned = auraEarned
        self.success = success
    }
}

@Model
final class CommunityPost {
    var id: UUID
    var authorName: String
    var authorAvatarSeed: String
    var body: String
    var createdAt: Date
    var likes: Int
    @Relationship(deleteRule: .cascade, inverse: \PostReply.parent)
    var replies: [PostReply] = []

    init(
        id: UUID = UUID(),
        authorName: String,
        authorAvatarSeed: String = "✨",
        body: String,
        createdAt: Date = .now,
        likes: Int = 0
    ) {
        self.id = id
        self.authorName = authorName
        self.authorAvatarSeed = authorAvatarSeed
        self.body = body
        self.createdAt = createdAt
        self.likes = likes
    }
}

@Model
final class PostReply {
    var id: UUID
    var authorName: String
    var authorAvatarSeed: String
    var body: String
    var createdAt: Date
    var parent: CommunityPost?

    init(
        id: UUID = UUID(),
        authorName: String,
        authorAvatarSeed: String = "✨",
        body: String,
        createdAt: Date = .now,
        parent: CommunityPost? = nil
    ) {
        self.id = id
        self.authorName = authorName
        self.authorAvatarSeed = authorAvatarSeed
        self.body = body
        self.createdAt = createdAt
        self.parent = parent
    }
}

@Model
final class QuizAnswer {
    var id: UUID
    var prompt: String
    var answer: String
    var order: Int

    init(id: UUID = UUID(), prompt: String, answer: String, order: Int) {
        self.id = id
        self.prompt = prompt
        self.answer = answer
        self.order = order
    }
}

struct Quest: Identifiable, Hashable {
    let id: String
    let title: String
    let blurb: String
    let emoji: String
    let difficulty: Int
    let auraReward: Int
    let category: String
}
