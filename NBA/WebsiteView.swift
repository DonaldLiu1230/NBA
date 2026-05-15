import SwiftUI

struct WebsiteView: View {
    var body: some View {
        NavigationStack {
            WebView(url: URL(string: "https://www.nba.com")!)
                .navigationTitle("NBA 官方網站")
        }
    }
}

#Preview {
    WebsiteView()
}
