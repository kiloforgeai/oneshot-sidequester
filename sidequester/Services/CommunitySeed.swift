import Foundation

struct SeedPost {
    let author: String
    let avatar: String
    let body: String
    let hoursAgo: Int
    let likes: Int
    let replies: [SeedReply]
}

struct SeedReply {
    let author: String
    let avatar: String
    let body: String
    let hoursAgo: Int
}

enum CommunitySeed {
    static let posts: [SeedPost] = [
        SeedPost(author: "lorepilled", avatar: "🌙", body: "did the stranger photo quest today. she took 14 shots until i looked like the main character. unlocked something.", hoursAgo: 1, likes: 32, replies: [
            SeedReply(author: "auraknight", avatar: "⚔️", body: "the 14 shots part is the lore", hoursAgo: 1),
            SeedReply(author: "scrollfree", avatar: "🕊️", body: "this is exactly what this app is for", hoursAgo: 0)
        ]),
        SeedPost(author: "trickster99", avatar: "🃏", body: "danced in public quest. 3 people laughed WITH me, 1 joined. recommend.", hoursAgo: 3, likes: 87, replies: [
            SeedReply(author: "questmaiden", avatar: "🌷", body: "ok i need to try this", hoursAgo: 2)
        ]),
        SeedPost(author: "midnightwander", avatar: "🌒", body: "sunrise quest at 5am. i forgot the world has colors before instagram opens.", hoursAgo: 6, likes: 124, replies: []),
        SeedPost(author: "auraknight", avatar: "⚔️", body: "streak: 12 days. i don't recognize myself in the best way.", hoursAgo: 9, likes: 56, replies: [
            SeedReply(author: "lorepilled", avatar: "🌙", body: "what's been the hardest quest?", hoursAgo: 8),
            SeedReply(author: "auraknight", avatar: "⚔️", body: "open mic. i did NOT perform but i went.", hoursAgo: 8)
        ]),
        SeedPost(author: "feralcottage", avatar: "🍄", body: "thrift fit quest unlocked: cowboy shirt + ballet flats + cargo skirt. iconic? unclear. aura? infinite.", hoursAgo: 10, likes: 201, replies: [
            SeedReply(author: "trickster99", avatar: "🃏", body: "post the fit coward", hoursAgo: 9)
        ]),
        SeedPost(author: "scrollfree", avatar: "🕊️", body: "phone in a drawer til noon. i made breakfast. i WATERED PLANTS. i felt like a person.", hoursAgo: 14, likes: 88, replies: []),
        SeedPost(author: "questmaiden", avatar: "🌷", body: "wrote a handwritten letter to my grandma. she called crying. aura uncapped.", hoursAgo: 20, likes: 312, replies: [
            SeedReply(author: "midnightwander", avatar: "🌒", body: "this is the one", hoursAgo: 19)
        ]),
        SeedPost(author: "northstar", avatar: "⭐", body: "took the bus to the end of the line. ended up at a beach i didn't know existed. spent 2 hours. no service. best day.", hoursAgo: 24, likes: 167, replies: []),
        SeedPost(author: "verdant", avatar: "🌿", body: "planted basil. named her Beatrice. she lives or i live, not both.", hoursAgo: 30, likes: 245, replies: [
            SeedReply(author: "feralcottage", avatar: "🍄", body: "stakes appropriately set", hoursAgo: 29)
        ]),
        SeedPost(author: "ironsong", avatar: "🔥", body: "cold plunge done. 2:11. i made noises i did not know i could make. ascending now.", hoursAgo: 36, likes: 73, replies: []),
        SeedPost(author: "lorepilled", avatar: "🌙", body: "compliment 3 strangers quest. realized i never get complimented. realized i should keep going.", hoursAgo: 42, likes: 198, replies: []),
        SeedPost(author: "auraknight", avatar: "⚔️", body: "open mic regulars are the kindest people on earth. don't let the room scare you off.", hoursAgo: 50, likes: 92, replies: []),
        SeedPost(author: "trickster99", avatar: "🃏", body: "barefoot grass quest. neighbor watched me from window. ✋😐. aura earned anyway.", hoursAgo: 60, likes: 411, replies: [
            SeedReply(author: "questmaiden", avatar: "🌷", body: "we love a witness", hoursAgo: 59)
        ]),
        SeedPost(author: "northstar", avatar: "⭐", body: "drew a stranger at the cafe. she busted me. now we're friends. quest within a quest.", hoursAgo: 70, likes: 256, replies: []),
        SeedPost(author: "verdant", avatar: "🌿", body: "the trick isn't doing the quest. the trick is being the person who would.", hoursAgo: 80, likes: 502, replies: [])
    ]
}
