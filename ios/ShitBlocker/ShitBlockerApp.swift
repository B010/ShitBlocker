import SwiftUI

@main
struct ShitBlockerApp: App {
    var body: some Scene {
        WindowGroup {
            TabView {
                SiteView(site: .instagram)
                    .tabItem { Label("Instagram", systemImage: "camera") }
                SiteView(site: .youtube)
                    .tabItem { Label("YouTube", systemImage: "play.rectangle") }
            }
        }
    }
}
