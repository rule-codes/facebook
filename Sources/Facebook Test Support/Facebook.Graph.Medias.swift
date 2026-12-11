import Facebook
public import Facebook_Graph

extension Facebook.Graph.Medias {
    public static func holding(_ media: [Facebook.Graph.Media]) -> Self {
        Self(
            list: { input throws(Facebook.Failure) in
                Facebook.Graph.List(data: Array(media.prefix(input.limit ?? 25)))
            },
            retrieve: { input throws(Facebook.Failure) in
                guard let post = media.first(where: { $0.id == input.id }) else { throw .missing }
                return post
            }
        )
    }
}
