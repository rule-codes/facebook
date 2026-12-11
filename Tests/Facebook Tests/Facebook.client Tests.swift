#if HTTPClient
    import Facebook
    import Facebook_Graph
    import Facebook_HTTP_Client
    import Facebook_Test_Support
    import Facebook_Threads
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Synchronization
    import Testing

    extension Facebook.Credential {
        @Suite
        struct Test {
            @Suite
            struct Integration {}
        }
    }

    extension Facebook.Credential.Test.Integration {
        @Test
        func `the Graph client sends each call to graph.facebook.com with the call's token`() async throws {
            let asked = Mutex<[HTTP.Router.Request]>([])
            let fake = Facebook.Graph.API.served(.holding(pages: [.invented(1)]))
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return await fake(request)
            }
            let graph = Facebook.Graph.API(over: Facebook.Graph.client(over: network))

            #expect(try await graph.pages.retrieve(id: "page_1", fields: .all, access: try bearer("user")) == .invented(1))
            let request = try #require(asked.withLock { $0.first })
            #expect(request.target.reference == "https://graph.facebook.com/v27.0/page_1?fields=id,name,access_token,instagram_business_account")
            #expect(request.headers[.authorization].first?.text == "Bearer user")
        }

        @Test
        func `the upload client sends the video to rupload.facebook.com`() async throws {
            let asked = Mutex<[HTTP.Router.Request]>([])
            let fake = Facebook.Graph.Upload.served(.invented)
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return await fake(request)
            }
            let upload = Facebook.Graph.Upload(over: Facebook.Graph.Upload.client(over: network))
            let file = Facebook.Graph.Upload.File(address: IETF.RFC.`3986`.URI(unchecked: "https://example.com/film.mp4"))

            #expect(try await upload.video(id: "reel_1", authorization: .init(token: "page"), file: file).success)
            let request = try #require(asked.withLock { $0.first })
            #expect(request.target.reference == "https://rupload.facebook.com/video-upload/v27.0/reel_1")
            #expect(request.headers[.authorization].first?.text == "OAuth page")
        }

        @Test
        func `the Threads client sends each call to graph.threads.com`() async throws {
            let asked = Mutex<[HTTP.Router.Request]>([])
            let fake = Facebook.Threads.API.served(.holding(profile: .invented(1)))
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return await fake(request)
            }
            let threads = Facebook.Threads.API(over: Facebook.Threads.client(over: network))

            #expect(try await threads.tokens.refresh(.refresh("long")).access == "renewed-long")
            let request = try #require(asked.withLock { $0.first })
            #expect(request.target.reference == "https://graph.threads.com/refresh_access_token?grant_type=th_refresh_token&access_token=long")
        }
    }
#endif
