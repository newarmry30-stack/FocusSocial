import SwiftUI

struct AppSettings {
    @AppStorage("hideIgReels") static var hideIgReels: Bool = true
    @AppStorage("hideIgExplore") static var hideIgExplore: Bool = true
    @AppStorage("hideIgFeed") static var hideIgFeed: Bool = true
    @AppStorage("hideYtShorts") static var hideYtShorts: Bool = true
    @AppStorage("hideYtBell") static var hideYtBell: Bool = true
    @AppStorage("hideTiktokFeed") static var hideTiktokFeed: Bool = true
}

enum AppTab: String, CaseIterable, Identifiable {
    case dashboard = "Kontrol Paneli"
    case instagram = "Instagram"
    case youtube = "YouTube"
    case tiktok = "TikTok"
    
    var id: String { rawValue }
    
    var icon: String {
        switch self {
        case .dashboard: return "slider.horizontal.3"
        case .instagram: return "camera.circle.fill"
        case .youtube: return "play.rectangle.fill"
        case .tiktok: return "music.note"
        }
    }
}

struct ContentView: View {
    @State private var selectedTab: AppTab = .dashboard
    
    // Toggles
    @AppStorage("hideIgReels") private var hideIgReels: Bool = true
    @AppStorage("hideIgExplore") private var hideIgExplore: Bool = true
    @AppStorage("hideIgFeed") private var hideIgFeed: Bool = true
    @AppStorage("hideYtShorts") private var hideYtShorts: Bool = true
    @AppStorage("hideYtBell") private var hideYtBell: Bool = true
    @AppStorage("hideTiktokFeed") private var hideTiktokFeed: Bool = true
    
    // Web Navigation States
    @State private var canGoBack: Bool = false
    @State private var canGoForward: Bool = false
    @State private var isLoading: Bool = false
    @State private var reloadTrigger: Bool = false
    
    var body: some View {
        ZStack(alignment: .bottom) {
            Color(.systemBackground).edgesIgnoringSafeArea(.all)
            
            VStack(spacing: 0) {
                // Top Navigation Bar
                headerView
                
                Divider()
                
                // Content View
                ZStack {
                    if selectedTab == .dashboard {
                        DashboardView(
                            hideIgReels: $hideIgReels,
                            hideIgExplore: $hideIgExplore,
                            hideIgFeed: $hideIgFeed,
                            hideYtShorts: $hideYtShorts,
                            hideYtBell: $hideYtBell,
                            hideTiktokFeed: $hideTiktokFeed,
                            onOpenPlatform: { tab in
                                withAnimation { selectedTab = tab }
                            }
                        )
                    } else if selectedTab == .instagram {
                        WebViewContainer(
                            platform: .instagram,
                            canGoBack: $canGoBack,
                            canGoForward: $canGoForward,
                            isLoading: $isLoading,
                            reloadTrigger: $reloadTrigger
                        )
                    } else if selectedTab == .youtube {
                        WebViewContainer(
                            platform: .youtube,
                            canGoBack: $canGoBack,
                            canGoForward: $canGoForward,
                            isLoading: $isLoading,
                            reloadTrigger: $reloadTrigger
                        )
                    } else if selectedTab == .tiktok {
                        WebViewContainer(
                            platform: .tiktok,
                            canGoBack: $canGoBack,
                            canGoForward: $canGoForward,
                            isLoading: $isLoading,
                            reloadTrigger: $reloadTrigger
                        )
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                
                // Bottom Tab Bar
                bottomTabBar
            }
        }
    }
    
    // MARK: - Header
    private var headerView: some View {
        HStack {
            if selectedTab != .dashboard {
                HStack(spacing: 12) {
                    Button(action: {
                        UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
                    }) {
                        Image(systemName: "chevron.backward")
                            .font(.system(size: 16, weight: .semibold))
                    }
                    Button(action: { reloadTrigger = true }) {
                        Image(systemName: "arrow.clockwise")
                            .font(.system(size: 16, weight: .semibold))
                    }
                }
            } else {
                HStack(spacing: 8) {
                    Image(systemName: "shield.lefthalf.filled")
                        .foregroundColor(.blue)
                        .font(.system(size: 18, weight: .bold))
                    Text("FocusSocial")
                        .font(.system(size: 18, weight: .bold))
                }
            }
            
            Spacer()
            
            // Focus Status Badge
            HStack(spacing: 6) {
                Circle().fill(Color.green).frame(width: 8, height: 8)
                Text("Kalkan Aktif")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundColor(.green)
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 4)
            .background(Color.green.opacity(0.12))
            .cornerRadius(12)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
    }
    
    // MARK: - Bottom Bar
    private var bottomTabBar: some View {
        HStack {
            ForEach(AppTab.allCases) { tab in
                Button(action: {
                    let impact = UIImpactFeedbackGenerator(style: .light)
                    impact.impactOccurred()
                    withAnimation(.easeInOut(duration: 0.15)) {
                        selectedTab = tab
                    }
                }) {
                    VStack(spacing: 3) {
                        Image(systemName: tab.icon)
                            .font(.system(size: 20, weight: selectedTab == tab ? .bold : .regular))
                        Text(tab.rawValue)
                            .font(.system(size: 10, weight: selectedTab == tab ? .bold : .medium))
                    }
                    .frame(maxWidth: .infinity)
                    .foregroundColor(selectedTab == tab ? .blue : .secondary)
                }
            }
        }
        .padding(.top, 8)
        .padding(.bottom, 22)
        .background(Color(.secondarySystemBackground))
    }
}

// MARK: - Dashboard View
struct DashboardView: View {
    @Binding var hideIgReels: Bool
    @Binding var hideIgExplore: Bool
    @Binding var hideIgFeed: Bool
    @Binding var hideYtShorts: Bool
    @Binding var hideYtBell: Bool
    @Binding var hideTiktokFeed: Bool
    var onOpenPlatform: (AppTab) -> Void
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // Banner
                VStack(spacing: 8) {
                    Text("🛡️ Odaklanma Kontrol Paneli")
                        .font(.system(size: 22, weight: .bold))
                    Text("Bağımlılık döngülerini kıran, sadeleştirilmiş sosyal medya merkezi.")
                        .font(.system(size: 13))
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                }
                .padding(.top, 10)
                
                // Instagram Section
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Label("Instagram Filtreleri", systemImage: "camera.circle.fill")
                            .font(.system(size: 16, weight: .bold))
                            .foregroundColor(.pink)
                        Spacer()
                        Button("Aç") { onOpenPlatform(.instagram) }
                            .font(.system(size: 13, weight: .semibold))
                    }
                    
                    ToggleRow(title: "Reels Sekmesini Gizle", subtitle: "Alt menüdeki Reels butonu yok edilir", isOn: $hideIgReels)
                    ToggleRow(title: "Keşfet (Mercek) Gizle", subtitle: "Algoritmik keşfet ızgarası tamamen silinir", isOn: $hideIgExplore)
                    ToggleRow(title: "Ana Akış (Feed) Gizle", subtitle: "Zaman çalan ana akış gönderileri kapatılır, sadece DM/mesajlar kalır", isOn: $hideIgFeed)
                }
                .padding(16)
                .background(Color(.secondarySystemBackground))
                .cornerRadius(18)
                
                // YouTube Section
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Label("YouTube Filtreleri", systemImage: "play.rectangle.fill")
                            .font(.system(size: 16, weight: .bold))
                            .foregroundColor(.red)
                        Spacer()
                        Button("Aç") { onOpenPlatform(.youtube) }
                            .font(.system(size: 13, weight: .semibold))
                    }
                    
                    ToggleRow(title: "Shorts'u Tamamen Gizle", subtitle: "Shorts butonu ve feed rafları silinir, linkler normal videoya çevrilir", isOn: $hideYtShorts)
                    ToggleRow(title: "Bildirim Çanı İkonunu Gizle", subtitle: "Sürekli dikkat dağıtan bildirim ikonu ve kırmızı noktalar kaldırılır", isOn: $hideYtBell)
                }
                .padding(16)
                .background(Color(.secondarySystemBackground))
                .cornerRadius(18)
                
                // TikTok Section
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Label("TikTok Filtreleri", systemImage: "music.note")
                            .font(.system(size: 16, weight: .bold))
                            .foregroundColor(.cyan)
                        Spacer()
                        Button("Aç") { onOpenPlatform(.tiktok) }
                            .font(.system(size: 13, weight: .semibold))
                    }
                    
                    ToggleRow(title: "Sonsuz Akışı (FYP) Kilitle", subtitle: "For You video akışı devre dışı bırakılır, sadece arama ve profiller açık kalır", isOn: $hideTiktokFeed)
                }
                .padding(16)
                .background(Color(.secondarySystemBackground))
                .cornerRadius(18)
                
                Spacer(minLength: 40)
            }
            .padding(.horizontal, 16)
        }
    }
}

struct ToggleRow: View {
    let title: String
    let subtitle: String
    @Binding var isOn: Bool
    
    var body: some View {
        Toggle(isOn: $isOn) {
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.system(size: 14, weight: .semibold))
                Text(subtitle)
                    .font(.system(size: 11))
                    .foregroundColor(.secondary)
            }
        }
        .padding(.vertical, 4)
    }
}
