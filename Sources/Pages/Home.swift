import Foundation
import Ignite

struct App {
    let title: String
    let imageString: String
    let iPhoneFrame: String
    let pageURL: String
}

struct Home: StaticPage {
    var title = "my Apps"

    let apps: [App] = [
      App(title: "Handsfree Laptimer", imageString: "/images/screenshotHandsfreeLaptimer.png", iPhoneFrame: "/images/iphoneFrame white.png", pageURL: "https://laptimer.matswiese.app"),
    ]

  var body: some HTML {
      // Hero: background image with dark overlay, iPhone mockup + app info
      Section {
        // Profile Image in a Circle
        Image("/images/Profile/IMG_7893.jpeg", description: "Profile photo")
          .frame(width: 350, height: 350)
          .class("rounded-circle", "object-fit-cover", "d-block", "mx-auto", "shadow")
          .margin(.top, 30)
      }
      //.style(.backgroundImage, "linear-gradient(rgba(54,59,61,0.8),rgba(54,59,61,0.8)),url('/images/bergsee.jpg')")
      .style(.backgroundImage, "url('/images/bergsee.jpg')")
      .style(.backgroundSize, "cover")
      .style(.backgroundPosition, "center -100px")
      .style(.borderRadius, "0 0 40px 40px")
      .padding(.top, 60)
      .padding(.bottom, 80)
    VStack(alignment: .center) {
      Section {
        VStack(alignment: .center, spacing: 10) {
          //        AboutMe-Text
          Text("Hi guys, welcome to my portfolio.")
            .font(.title3)
          Text("My name is Mats Wiese. Beside sports, I was always interested in technics, computers and stuff. After becoming a sportsscientist and working as a therapist for people with psychosomatic deseases for over a decade, I decided to lean in and learn coding. I started with SwiftUI, because there are enough ideas in my head to build an app for that.")
            .font(.title4)
            .fontWeight(.thin)
        }
        .horizontalAlignment(.center)
        .frame(width: 800)
        .padding(.top, 40)
      }
      // Apps grid
      Section {
        let app = apps[0]
        VStack(alignment: .center) {
          LinkGroup(target: app.pageURL) {
            VStack(alignment: .center) {
              ZStack {
                Image(decorative: "\(app.iPhoneFrame)")
                  .resizable()
                  .frame(height: 520)
                Image(decorative: "\(app.imageString)")
                  .resizable()
                  .frame(height: 480)
                  .style(.borderRadius, "18px")
                  .padding(.top, 10)
              }
              Text(app.title)
                .font(.title3)
                .fontWeight(.thin)
                .margin(.top, 20)
            }
          }
        }
      }
      .background("#000000")
      .padding(.vertical, 60)
      .padding(.horizontal, 40)
    }
  }
}
