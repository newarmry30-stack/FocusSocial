import Foundation

enum Platform: String, CaseIterable, Identifiable {
    case instagram = "Instagram"
    case youtube = "YouTube"
    case tiktok = "TikTok"
    
    var id: String { rawValue }
    
    var initialURL: URL {
        switch self {
        case .instagram:
            return URL(string: "https://www.instagram.com/")!
        case .youtube:
            return URL(string: "https://m.youtube.com/")!
        case .tiktok:
            return URL(string: "https://www.tiktok.com/")!
        }
    }
    
    var iconName: String {
        switch self {
        case .instagram:
            return "camera.circle.fill"
        case .youtube:
            return "play.rectangle.fill"
        case .tiktok:
            return "music.note"
        }
    }
    
    func generateScript() -> String {
        switch self {
        case .instagram:
            return FilterScripts.getInstagramScript(
                hideReels: UserDefaults.standard.bool(forKey: "hideIgReels"),
                hideExplore: UserDefaults.standard.bool(forKey: "hideIgExplore"),
                hideFeed: UserDefaults.standard.bool(forKey: "hideIgFeed")
            )
        case .youtube:
            return FilterScripts.getYouTubeScript(
                hideShorts: UserDefaults.standard.bool(forKey: "hideYtShorts"),
                hideNotifications: UserDefaults.standard.bool(forKey: "hideYtBell")
            )
        case .tiktok:
            return FilterScripts.getTikTokScript(
                hideFeed: UserDefaults.standard.bool(forKey: "hideTiktokFeed")
            )
        }
    }
}
