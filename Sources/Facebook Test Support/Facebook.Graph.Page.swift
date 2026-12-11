public import Facebook_Graph

extension Facebook.Graph.Page {
    public static func invented(_ number: Cardinal) -> Self {
        Self(
            id: ID("page_\(number)"),
            name: "Page \(number)",
            token: "page-token-\(number)",
            instagram: .init(id: Facebook.Graph.Account.ID("account_\(number)"))
        )
    }
}

extension Facebook.Graph.Account {
    public static func invented(_ number: Cardinal) -> Self {
        Self(id: ID("account_\(number)"), username: "account\(number)")
    }
}

extension Facebook.Graph.Media {
    public static func invented(_ number: Cardinal) -> Self {
        Self(
            id: ID("media_\(number)"),
            permalink: IETF.RFC.`3986`.URI(unchecked: "https://www.instagram.com/reel/\(number)/"),
            caption: "Film \(number)",
            timestamp: "2026-12-04T22:08:46+0000"
        )
    }
}
