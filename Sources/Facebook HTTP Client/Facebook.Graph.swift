#if HTTPClient
    public import Facebook_Graph
    public import HTTP
    public import HTTP_Client
    import IETF_RFC_3986

    extension Facebook.Graph {
        public static func client(over client: HTTP.Client) -> HTTP.Client {
            client.origin(IETF.RFC.`3986`.URI(unchecked: "https://graph.facebook.com"))
        }
    }
#endif
