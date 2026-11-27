import Foundation

/// FilterScripts manages high-performance transparent CSS and JavaScript injection
/// to surgically eliminate Reels, Explore, Home Feed, Shorts, Notifications, and TikTok FYP.
struct FilterScripts {
    
    // MARK: - Instagram Filter Script
    static func getInstagramScript(hideReels: Bool = true, hideExplore: Bool = true, hideFeed: Bool = true) -> String {
        return """
        (function() {
            const hideReels = \(hideReels);
            const hideExplore = \(hideExplore);
            const hideFeed = \(hideFeed);

            let css = '';
            
            if (hideExplore) {
                css += `
                    a[href*="/explore/"],
                    a[aria-label*="Explore"],
                    a[aria-label*="Keşfet"],
                    a[aria-label*="Ara"],
                    svg[aria-label="Explore"],
                    svg[aria-label="Keşfet"] {
                        display: none !important;
                    }
                `;
            }
            
            if (hideReels) {
                css += `
                    a[href*="/reels/"],
                    a[aria-label*="Reels"],
                    svg[aria-label="Reels"],
                    svg[aria-label="Klipler"] {
                        display: none !important;
                    }
                `;
            }
            
            if (hideFeed) {
                // Hide home feed posts / infinite feed
                css += `
                    main[role="main"] > section > div > div > div > article,
                    article[role="article"],
                    div[data-testid="feed-post"],
                    article:has(a[href*="/reels/"]),
                    section > div > div > div > div:has(article) {
                        display: none !important;
                    }
                `;
            }

            const style = document.createElement('style');
            style.type = 'text/css';
            style.id = 'focus-social-instagram-filter';
            style.appendChild(document.createTextNode(css));
            (document.head || document.documentElement).appendChild(style);

            function sanitizeInstagram() {
                const path = window.location.pathname;
                if ((hideReels && path.startsWith('/reels')) || (hideExplore && path.startsWith('/explore'))) {
                    console.log('[FocusSocial] Blocked Instagram Reels/Explore. Redirecting...');
                    window.location.replace('/');
                    return;
                }

                // If feed is hidden and we are on home feed, show aesthetic clean focus card
                if (hideFeed && (path === '/' || path === '')) {
                    if (!document.getElementById('focus-social-feed-placeholder')) {
                        const main = document.querySelector('main') || document.body;
                        const card = document.createElement('div');
                        card.id = 'focus-social-feed-placeholder';
                        card.style.cssText = 'margin:30px 16px;padding:24px;background:rgba(255,255,255,0.06);border:1px solid rgba(255,255,255,0.1);border-radius:20px;text-align:center;font-family:-apple-system,sans-serif;color:#fff;backdrop-filter:blur(20px);';
                        card.innerHTML = '<div style=\"font-size:32px;margin-bottom:8px;\">✨</div><h3 style=\"margin:0 0 8px;font-size:18px;font-weight:600;\">Odaklanma Modu Aktif</h3><p style=\"font-size:13px;color:#a0a0a0;line-height:1.5;margin:0;\">Zaman çalmaması için ana akış gönderileri ve keşfet gizlendi.<br>Direkt mesajlarınıza (DM) ve profilinize normal şekilde erişebilirsiniz.</p>';
                        main.prepend(card);
                    }
                } else {
                    const card = document.getElementById('focus-social-feed-placeholder');
                    if (card && path !== '/' && path !== '') card.remove();
                }
            }

            sanitizeInstagram();
            const observer = new MutationObserver(sanitizeInstagram);
            observer.observe(document.body || document.documentElement, { childList: true, subtree: true });
        })();
        """
    }
    
    // MARK: - YouTube Filter Script
    static func getYouTubeScript(hideShorts: Bool = true, hideNotifications: Bool = true) -> String {
        return """
        (function() {
            const hideShorts = \(hideShorts);
            const hideNotifications = \(hideNotifications);

            let css = '';

            if (hideShorts) {
                css += `
                    ytm-pivot-bar-item-renderer:has([aria-label*="Shorts"]),
                    ytm-pivot-bar-item-renderer[aria-label*="Shorts"],
                    ytm-reel-shelf-renderer,
                    ytd-reel-shelf-renderer,
                    ytm-shorts-lockup-view-model,
                    [is-shorts],
                    a[href^="/shorts"],
                    ytm-video-with-context-renderer:has(a[href^="/shorts"]) {
                        display: none !important;
                    }
                `;
            }

            if (hideNotifications) {
                // Completely hide notification bell icon and badge
                css += `
                    a[href*="/notifications"],
                    button[aria-label*="Notification"],
                    button[aria-label*="Bildirim"],
                    ytm-notification-topbar-button-renderer,
                    .notification-topbar-button-renderer,
                    c3-icon[type="notifications"],
                    c3-icon[type="notifications_none"] {
                        display: none !important;
                        visibility: hidden !important;
                        pointer-events: none !important;
                    }
                `;
            }

            const style = document.createElement('style');
            style.type = 'text/css';
            style.id = 'focus-social-youtube-filter';
            style.appendChild(document.createTextNode(css));
            (document.head || document.documentElement).appendChild(style);

            function sanitizeYouTube() {
                const path = window.location.pathname;
                // If user clicks a short link, convert it to normal video player
                if (hideShorts && path.startsWith('/shorts/')) {
                    const videoId = path.split('/')[2];
                    if (videoId) {
                        window.location.replace('/watch?v=' + videoId);
                        return;
                    }
                }
            }

            sanitizeYouTube();
            const observer = new MutationObserver(sanitizeYouTube);
            observer.observe(document.body || document.documentElement, { childList: true, subtree: true });
        })();
        """
    }
    
    // MARK: - TikTok Filter Script
    static func getTikTokScript(hideFeed: Bool = true) -> String {
        return """
        (function() {
            const hideFeed = \(hideFeed);
            if (!hideFeed) return;

            const css = `
                [data-e2e="recommend-list-item-container"],
                .tiktok-x6y88p-DivItemContainerV2,
                div[class*="DivVideoFeed"],
                div[class*="DivFeedContainer"] {
                    display: none !important;
                }
            `;
            const style = document.createElement('style');
            style.type = 'text/css';
            style.id = 'focus-social-tiktok-filter';
            style.appendChild(document.createTextNode(css));
            (document.head || document.documentElement).appendChild(style);

            function sanitizeTikTok() {
                if (window.location.pathname === '/' || window.location.pathname === '') {
                    if (!document.getElementById('focus-social-tiktok-banner')) {
                        const banner = document.createElement('div');
                        banner.id = 'focus-social-tiktok-banner';
                        banner.style.cssText = 'position:fixed;top:40%;left:8%;right:8%;padding:24px;background:#161823;color:#fff;border-radius:20px;text-align:center;font-family:-apple-system,sans-serif;box-shadow:0 12px 36px rgba(0,0,0,0.6);border:1px solid rgba(255,255,255,0.1);z-index:99999;';
                        banner.innerHTML = '<h3 style=\"margin:0 0 10px;color:#fe2c55;font-size:18px;\">🛡️ TikTok Feed Devre Dışı</h3><p style=\"font-size:13px;color:#bbb;line-height:1.5;\">Sonsuz video akışı engellendi.<br>Arama veya profil linkleriyle doğrudan içerik görebilirsiniz.</p>';
                        document.body.appendChild(banner);
                    }
                } else {
                    const existing = document.getElementById('focus-social-tiktok-banner');
                    if (existing) existing.remove();
                }
            }

            sanitizeTikTok();
            const observer = new MutationObserver(sanitizeTikTok);
            observer.observe(document.body || document.documentElement, { childList: true, subtree: true });
        })();
        """
    }
}
