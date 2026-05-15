import SwiftUI

struct ContentView: View {
    @State private var featuredTeamNames: [String] = []

    var body: some View {
        TabView {
            Tab("球隊", systemImage: "basketball") {
                TeamListView(featuredTeamNames: $featuredTeamNames)
            }

            Tab("精選", systemImage: "star") {
                FeaturedTeamsView(featuredTeamNames: $featuredTeamNames)
            }

            Tab("官方網站", systemImage: "globe") {
                WebsiteView()
            }
        }
    }
}

#Preview {
    ContentView()
}
