import Foundation
import Ignite

@main
struct IgniteWebsite {
    static func main() async {
        var site = MatsWiese()

        do {
            try await site.publish()
        } catch {
            print(error.localizedDescription)
        }
    }
}

struct MatsWiese: Site {
    var name = "MatsWiese.app"
    var url = URL(static: "https://matswiese.app")
    var builtInIconsEnabled = true

    var author = "Mats Wiese"

    var homePage = Home()
    var layout = MainLayout()
}
