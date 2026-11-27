import Foundation

/// Cada site: página inicial, caminhos bloqueados e CSS que esconde Reels/Shorts.
/// Se Instagram/YouTube mudarem o layout, ajuste os seletores aqui.
enum Site {
    case instagram, youtube

    var home: URL {
        switch self {
        case .instagram: return URL(string: "https://www.instagram.com/")!
        case .youtube: return URL(string: "https://m.youtube.com/")!
        }
    }

    /// Qualquer URL cujo caminho começa com isso é bloqueada e volta para a home.
    var blockedPaths: [String] {
        switch self {
        case .instagram: return ["/reels", "/reel/"]
        case .youtube: return ["/shorts"]
        }
    }

    var css: String {
        switch self {
        case .instagram:
            return """
            a[href^="/reels"], a[href*="/reel/"] { display: none !important; }
            """
        case .youtube:
            return """
            a[href^="/shorts"], ytm-reel-shelf-renderer, ytm-shorts-lockup-view-model,
            ytm-shorts-lockup-view-model-v2, ytd-reel-shelf-renderer, ytd-rich-shelf-renderer[is-shorts],
            ytm-pivot-bar-item-renderer:has(.pivot-shorts), grid-shelf-view-model:has(a[href^="/shorts"]),
            ytm-rich-section-renderer:has(a[href^="/shorts"]) { display: none !important; }
            """
        }
    }
}
