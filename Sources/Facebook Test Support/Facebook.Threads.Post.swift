public import Facebook_Threads

extension Facebook.Threads.Post {
    public static func invented(_ number: Cardinal) -> Self {
        Self(id: ID("post_\(number)"), permalink: IETF.RFC.`3986`.URI(unchecked: "https://www.threads.com/@someone/post/\(number)"))
    }
}

extension Facebook.Threads.Profile {
    public static func invented(_ number: Cardinal) -> Self {
        Self(id: ID("profile_\(number)"), username: "someone\(number)")
    }
}
