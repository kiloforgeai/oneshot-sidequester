import Foundation

enum QuestCatalog {
    static let all: [Quest] = [
        Quest(id: "stranger-name", title: "Learn a stranger's name", blurb: "Strike up a conversation with someone new and remember their name like it's lore.", emoji: "🤝", difficulty: 1, auraReward: 100, category: "Connection"),
        Quest(id: "blue-thing", title: "Photograph something blue you've never noticed", blurb: "Slow down. Look up, look behind. Capture something blue that's been hiding in plain sight.", emoji: "🔵", difficulty: 1, auraReward: 75, category: "Awareness"),
        Quest(id: "new-walk", title: "Walk somewhere you've never been", blurb: "20 minutes minimum. No phone for directions until you're lost.", emoji: "🚶", difficulty: 2, auraReward: 150, category: "Adventure"),
        Quest(id: "compliment-three", title: "Sincerely compliment 3 strangers", blurb: "Not their outfit. Their vibe, their art, their dog. Watch the world warm up.", emoji: "💬", difficulty: 2, auraReward: 175, category: "Connection"),
        Quest(id: "cook-new", title: "Cook a dish you've never made", blurb: "Bonus aura if you don't follow the recipe exactly.", emoji: "🍳", difficulty: 2, auraReward: 200, category: "Craft"),
        Quest(id: "sunrise", title: "Watch a sunrise outside", blurb: "Set the alarm. Touch grass before the world wakes up.", emoji: "🌅", difficulty: 2, auraReward: 250, category: "Awareness"),
        Quest(id: "old-friend", title: "Call an old friend out of nowhere", blurb: "No agenda. No text first. Just ring them and say hi.", emoji: "📞", difficulty: 2, auraReward: 200, category: "Connection"),
        Quest(id: "no-phone-meal", title: "Eat a meal with zero phone", blurb: "No screens, no podcasts. Just you and the food. Photograph the empty plate.", emoji: "🍽️", difficulty: 1, auraReward: 100, category: "Discipline"),
        Quest(id: "thrift-fit", title: "Build a full outfit from a thrift store", blurb: "Under $30. Wear it the same day. Bonus aura for chaos.", emoji: "🧥", difficulty: 2, auraReward: 225, category: "Style"),
        Quest(id: "stranger-photo", title: "Ask a stranger to take your photo", blurb: "Somewhere you actually like. Build the album of your life.", emoji: "📸", difficulty: 2, auraReward: 150, category: "Connection"),
        Quest(id: "letter", title: "Write a real handwritten letter", blurb: "Stamp it. Mail it. To someone who'd never expect it.", emoji: "✉️", difficulty: 2, auraReward: 200, category: "Craft"),
        Quest(id: "open-mic", title: "Show up to an open mic", blurb: "Watch or perform. Either way, you went.", emoji: "🎤", difficulty: 3, auraReward: 400, category: "Adventure"),
        Quest(id: "skill-learn", title: "Learn a 1-minute skill from YouTube", blurb: "Coin trick, knot, whistle, juggle. Film yourself doing it.", emoji: "🪄", difficulty: 1, auraReward: 100, category: "Craft"),
        Quest(id: "cold-plunge", title: "Cold plunge or ice bath", blurb: "Two minutes minimum. The lore writes itself.", emoji: "🧊", difficulty: 3, auraReward: 350, category: "Discipline"),
        Quest(id: "museum-solo", title: "Visit a museum alone", blurb: "No headphones. Sit with one painting for 10 full minutes.", emoji: "🖼️", difficulty: 2, auraReward: 250, category: "Awareness"),
        Quest(id: "free-stuff", title: "Give something away for free", blurb: "On the sidewalk, on Buy Nothing, to a friend. Capture it leaving your hands.", emoji: "🎁", difficulty: 1, auraReward: 125, category: "Connection"),
        Quest(id: "dance-public", title: "Dance in public for 30 seconds", blurb: "Earbuds in, vibe out. Reality bends for those who don't care.", emoji: "💃", difficulty: 3, auraReward: 400, category: "Adventure"),
        Quest(id: "journal-page", title: "Fill a full journal page by hand", blurb: "Stream of consciousness. No editing. No re-reading.", emoji: "📓", difficulty: 1, auraReward: 100, category: "Craft"),
        Quest(id: "park-stranger", title: "Play with someone's dog at the park", blurb: "Ask first. Then become best friends for 5 minutes.", emoji: "🐕", difficulty: 1, auraReward: 100, category: "Connection"),
        Quest(id: "no-elevator", title: "Take stairs everywhere for a day", blurb: "Every floor, every building. Document the climbs.", emoji: "🪜", difficulty: 2, auraReward: 175, category: "Discipline"),
        Quest(id: "draw-stranger", title: "Sketch a stranger from across the room", blurb: "Don't let them notice. Show no one but yourself.", emoji: "✏️", difficulty: 2, auraReward: 200, category: "Craft"),
        Quest(id: "bookstore-pick", title: "Buy a book from a recommendation", blurb: "Ask a bookseller or stranger. Walk out with their pick.", emoji: "📚", difficulty: 1, auraReward: 150, category: "Awareness"),
        Quest(id: "barefoot-grass", title: "Stand barefoot in grass for 5 minutes", blurb: "No phone, no shoes, no thoughts. Just dirt and toes.", emoji: "🌱", difficulty: 1, auraReward: 75, category: "Awareness"),
        Quest(id: "10k-steps", title: "Hit 10,000 steps before noon", blurb: "Walk like you have somewhere to be — even if you don't.", emoji: "👟", difficulty: 2, auraReward: 250, category: "Discipline"),
        Quest(id: "stargaze", title: "Stargaze for 20 minutes", blurb: "Find a dark patch. Lie back. Name one constellation, real or invented.", emoji: "🌌", difficulty: 1, auraReward: 175, category: "Awareness"),
        Quest(id: "language-phrase", title: "Learn 5 phrases in a new language", blurb: "Use one on a stranger before the day ends.", emoji: "🗣️", difficulty: 2, auraReward: 200, category: "Craft"),
        Quest(id: "sunset-spot", title: "Find a new spot for sunset", blurb: "Not your usual one. Rooftop, hill, weird alley. Just somewhere new.", emoji: "🌇", difficulty: 1, auraReward: 150, category: "Adventure"),
        Quest(id: "leave-tip", title: "Leave a wildly generous tip", blurb: "On a small order. No reason. No witnesses needed.", emoji: "💸", difficulty: 1, auraReward: 100, category: "Connection"),
        Quest(id: "trash-five", title: "Pick up 5 pieces of trash on a walk", blurb: "Photo the pile. Earth aura is the rarest aura.", emoji: "🌍", difficulty: 1, auraReward: 100, category: "Awareness"),
        Quest(id: "ride-bus", title: "Ride a bus line to the end", blurb: "Get off there. Look around. Take a photo before riding back.", emoji: "🚌", difficulty: 2, auraReward: 225, category: "Adventure"),
        Quest(id: "new-coffee", title: "Try a coffee shop you've never entered", blurb: "Order the weirdest item. Sit. No laptop.", emoji: "☕", difficulty: 1, auraReward: 100, category: "Adventure"),
        Quest(id: "stretch-15", title: "Stretch for 15 minutes", blurb: "No phone, no podcast. Just you and your tightness.", emoji: "🧘", difficulty: 1, auraReward: 100, category: "Discipline"),
        Quest(id: "thank-mentor", title: "Tell someone they shaped you", blurb: "Teacher, coach, parent, friend. They probably don't know.", emoji: "💌", difficulty: 2, auraReward: 250, category: "Connection"),
        Quest(id: "plant-something", title: "Plant or repot something living", blurb: "Sprout, seed, succulent. Give it a name.", emoji: "🌿", difficulty: 1, auraReward: 125, category: "Craft"),
        Quest(id: "no-social", title: "Phone in a drawer until noon", blurb: "Take a photo *before* you put it away.", emoji: "🔒", difficulty: 2, auraReward: 200, category: "Discipline"),
        Quest(id: "live-music", title: "See live music tonight", blurb: "Local venue. Cover or free. Just go.", emoji: "🎶", difficulty: 2, auraReward: 300, category: "Adventure"),
        Quest(id: "draw-self", title: "Draw a self-portrait without a mirror", blurb: "From memory. Be brutal. Be funny.", emoji: "🎨", difficulty: 2, auraReward: 175, category: "Craft"),
        Quest(id: "make-eye-contact", title: "Hold eye contact with 5 people today", blurb: "Cashiers count. Smile after.", emoji: "👁️", difficulty: 1, auraReward: 75, category: "Awareness"),
        Quest(id: "swim-cold", title: "Swim somewhere outdoor", blurb: "Lake, ocean, river, fountain (carefully). Photo the splash.", emoji: "🏊", difficulty: 3, auraReward: 400, category: "Adventure"),
        Quest(id: "write-poem", title: "Write a 4-line poem about today", blurb: "Bad poems count. Especially bad poems.", emoji: "📝", difficulty: 1, auraReward: 125, category: "Craft")
    ]

    static func dailySelection(seed: Int = Calendar.current.ordinality(of: .day, in: .year, for: .now) ?? 0, count: Int = 8) -> [Quest] {
        var rng = SeededRNG(seed: UInt64(seed))
        return all.shuffled(using: &rng).prefix(count).map { $0 }
    }
}

struct SeededRNG: RandomNumberGenerator {
    var state: UInt64
    init(seed: UInt64) { self.state = seed == 0 ? 0xdead_beef : seed }
    mutating func next() -> UInt64 {
        state ^= state << 13
        state ^= state >> 7
        state ^= state << 17
        return state
    }
}
