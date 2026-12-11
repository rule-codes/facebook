import Facebook
public import Facebook_Graph

extension Facebook.Graph.Pages {
    public static func holding(_ pages: [Facebook.Graph.Page]) -> Self {
        Self(
            list: { input throws(Facebook.Failure) in
                Facebook.Graph.List(data: Array(pages.prefix(input.limit ?? 25)))
            },
            retrieve: { input throws(Facebook.Failure) in
                guard let page = pages.first(where: { $0.id == input.id }) else { throw .missing }
                return page
            }
        )
    }
}
