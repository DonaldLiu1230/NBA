import Foundation

struct NBATeam: Identifiable {
    let id = UUID()
    let englishName: String
    let chineseName: String
    let city: String
    let conference: String
    let division: String
    let arena: String
    let logoImage: String
    let description: String
    let websiteURL: String
}
