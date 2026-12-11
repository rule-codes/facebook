import Facebook
public import Facebook_Threads

extension Facebook.Threads.Posts {
    public static func holding(_ posts: [Facebook.Threads.Post]) -> Self {
        Self(retrieve: { input throws(Facebook.Failure) in
            guard let post = posts.first(where: { $0.id == input.id }) else { throw .missing }
            return post
        })
    }
}
