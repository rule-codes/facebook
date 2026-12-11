import Facebook
import Facebook_Graph
import Facebook_Test_Support
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_3986
import IETF_RFC_9110
import Interface
import Interface_Test_Support
import Testing

extension Facebook.Graph.API {
    @Suite
    struct Test {
        @Suite
        struct Unit {}

        @Suite
        struct Integration {}
    }
}

extension Facebook.Graph.API.Test.Unit {
    @Test
    func `a token call is a GET with the grant as its query`() throws {
        let credential = Facebook.Credential(id: "app", secret: "secret")
        let redirect = IETF.RFC.`3986`.URI(unchecked: "https://example.com/back")
        let code = Facebook.Graph.API.Call.tokens(.token(.code("abc", redirect: redirect, credential: credential)))
        let exchange = Facebook.Graph.API.Call.tokens(.token(.exchange("short", credential: credential)))

        let request = try Facebook.Graph.API.router.request(for: code)
        #expect(request.method == .get)
        #expect(
            request.target.reference
                == "/v27.0/oauth/access_token?client_id=app&client_secret=secret&code=abc&redirect_uri=https://example.com/back"
        )
        #expect(
            try Facebook.Graph.API.router.request(for: exchange).target.reference
                == "/v27.0/oauth/access_token?client_id=app&client_secret=secret&grant_type=fb_exchange_token&fb_exchange_token=short"
        )
        #expect(try Facebook.Graph.API.Laws.reads(code))
        #expect(try Facebook.Graph.API.Laws.reads(exchange))
    }

    @Test
    func `the Pages are read from the person's accounts with the token in the authorization field`() throws {
        let call = Facebook.Graph.API.Call.pages(.list(fields: .all, limit: 100, access: try bearer("user")))
        let request = try Facebook.Graph.API.router.request(for: call)

        #expect(request.method == .get)
        #expect(request.target.reference == "/v27.0/me/accounts?fields=id,name,access_token,instagram_business_account&limit=100")
        #expect(request.headers[.authorization].first?.text == "Bearer user")
        #expect(try Facebook.Graph.API.Laws.reads(call))
    }

    @Test
    func `each node is read at its id with its own fields`() throws {
        let token = try bearer("t")
        let calls: [(Facebook.Graph.API.Call, String)] = [
            (.pages(.retrieve(id: "1", fields: .all, access: token)), "/v27.0/1?fields=id,name,access_token,instagram_business_account"),
            (.accounts(.retrieve(id: "2", fields: .all, access: token)), "/v27.0/2?fields=id,username"),
            (.reels(.retrieve(id: "3", fields: .all, access: token)), "/v27.0/3?fields=id,status,permalink_url"),
            (.containers(.retrieve(id: "4", fields: .all, access: token)), "/v27.0/4?fields=id,status_code,status"),
            (.media(.retrieve(id: "5", fields: .all, access: token)), "/v27.0/5?fields=id,permalink,caption,timestamp"),
            (.media(.list(account: "2", fields: .all, limit: 10, access: token)), "/v27.0/2/media?fields=id,permalink,caption,timestamp&limit=10"),
        ]
        for (call, target) in calls {
            let request = try Facebook.Graph.API.router.request(for: call)
            #expect(request.method == .get)
            #expect(request.target.reference == target)
            #expect(try Facebook.Graph.API.Laws.reads(call))
        }
    }

    @Test
    func `the steps of a Reel are forms posted to the Page's video_reels`() throws {
        let start = Facebook.Graph.API.Call.reels(.step(page: "9", .start, access: try bearer("page")))
        let finish = Facebook.Graph.API.Call.reels(.step(page: "9", .finish("3", description: "A film"), access: try bearer("page")))

        let started = try Facebook.Graph.API.router.request(for: start)
        #expect(started.method == .post)
        #expect(started.target.reference == "/v27.0/9/video_reels")
        #expect(text(started.content) == "upload_phase=start")
        let finished = try Facebook.Graph.API.router.request(for: finish)
        #expect(text(finished.content) == "upload_phase=finish&video_id=3&video_state=PUBLISHED&description=A+film")
        #expect(finished.headers[.authorization].first?.text == "Bearer page")
        #expect(try Facebook.Graph.API.Laws.reads(start))
        #expect(try Facebook.Graph.API.Laws.reads(finish))
    }

    @Test
    func `an Instagram container is made and published as forms on the account`() throws {
        let video = IETF.RFC.`3986`.URI(unchecked: "https://example.com/film.mp4")
        let create = Facebook.Graph.API.Call.containers(.create(account: "2", .reel(video, caption: "A film"), access: try bearer("t")))
        let publish = Facebook.Graph.API.Call.containers(.publish(account: "2", Facebook.Creation(container: "4"), access: try bearer("t")))

        let created = try Facebook.Graph.API.router.request(for: create)
        #expect(created.method == .post)
        #expect(created.target.reference == "/v27.0/2/media")
        #expect(text(created.content) == "media_type=REELS&video_url=https%3A%2F%2Fexample.com%2Ffilm.mp4&caption=A+film&share_to_feed=true")
        let published = try Facebook.Graph.API.router.request(for: publish)
        #expect(published.target.reference == "/v27.0/2/media_publish")
        #expect(text(published.content) == "creation_id=4")
        #expect(try Facebook.Graph.API.Laws.reads(create))
        #expect(try Facebook.Graph.API.Laws.reads(publish))
    }

    @Test
    func `the consent is Facebook's dialog with the configuration in place of the scopes`() throws {
        let redirect = IETF.RFC.`3986`.URI(unchecked: "https://example.com/back")
        let scoped = Facebook.Graph.Consent(credential: .init(id: "app", secret: "s"), redirect: redirect, scopes: ["a", "b"], state: "x")
        let configured = Facebook.Graph.Consent(credential: .init(id: "app", secret: "s", configuration: "c"), redirect: redirect, scopes: ["a"], state: "x")

        #expect(
            try scoped.address.value
                == "https://www.facebook.com/v27.0/dialog/oauth?client_id=app&redirect_uri=https%3A%2F%2Fexample.com%2Fback&response_type=code&scope=a%2Cb&state=x"
        )
        #expect(
            try configured.address.value
                == "https://www.facebook.com/v27.0/dialog/oauth?client_id=app&redirect_uri=https%3A%2F%2Fexample.com%2Fback&response_type=code&config_id=c&state=x"
        )
    }
}

extension Facebook.Graph.API.Test.Integration {
    @Test
    func `the root built over the served fake answers each call as the implementation does`() async throws {
        let graph = Facebook.Graph.API(sending: Facebook.Graph.API.served(.holding(pages: [.invented(1)], accounts: [.invented(1)], media: [.invented(1)])))
        let token = try bearer("t")

        #expect(try await graph.pages.list(fields: .all, limit: 100, access: token).data == [.invented(1)])
        #expect(try await graph.pages.retrieve(id: "page_1", fields: .all, access: token) == .invented(1))
        #expect(try await graph.accounts.retrieve(id: "account_1", fields: .all, access: token) == .invented(1))
        #expect(try await graph.reels.step(page: "page_1", .start, access: token).video == "reel_page_1")
        #expect(try await graph.reels.step(page: "page_1", .finish("reel_page_1", description: "A film"), access: token).success == true)
        #expect(try await graph.reels.retrieve(id: "reel_page_1", fields: .all, access: token).address == "https://www.facebook.com/reel/reel_page_1")
        let video = IETF.RFC.`3986`.URI(unchecked: "https://example.com/film.mp4")
        let container = try await graph.containers.create(account: "account_1", .reel(video, caption: "A film"), access: token).id
        #expect(try await graph.containers.retrieve(id: container, fields: .all, access: token).status == "FINISHED")
        #expect(try await graph.containers.publish(account: "account_1", .init(container: container), access: token).id == "media_container_account_1")
        #expect(try await graph.media.list(account: "account_1", fields: .all, limit: 1, access: token).data == [.invented(1)])
        #expect(try await graph.media.retrieve(id: "media_1", fields: .all, access: token) == .invented(1))
        #expect(try await graph.tokens.token(.exchange("short", credential: .init(id: "app", secret: "s"))).access == "long-short")
    }

    @Test
    func `a node Meta does not know fails as missing and is read as none`() async throws {
        let graph = Facebook.Graph.API(sending: Facebook.Graph.API.served(.holding(pages: [.invented(1)])))
        let token = try bearer("t")

        await #expect(throws: Facebook.Failure.missing) {
            try await graph.pages.retrieve(id: "page_9", fields: .all, access: token)
        }
        let none = try await Facebook.Failure.found { () async throws(Facebook.Failure) in
            try await graph.pages.retrieve(id: "page_9", fields: .all, access: token)
        }
        #expect(none == nil)
        let found = try await Facebook.Failure.found { () async throws(Facebook.Failure) in
            try await graph.pages.retrieve(id: "page_1", fields: .all, access: token)
        }
        #expect(found == .invented(1))
    }

    @Test
    func `a call sent through the answer equals the implementation called directly`() async throws {
        let graph = Facebook.Graph.API.holding(pages: [.invented(1)])
        let pages = Interface.Path<Facebook.Graph.API, Facebook.Graph.API>.root.appending(Facebook.Graph.API.Structure.pages.self)
        let token = try bearer("t")

        #expect(await Facebook.Graph.API.Laws.answers(Facebook.Graph.Pages.Retrieve.self, .init(id: "page_1", fields: .all, access: token), at: pages, as: graph))
        #expect(await Facebook.Graph.API.Laws.answers(Facebook.Graph.Pages.Retrieve.self, .init(id: "page_9", fields: .all, access: token), at: pages, as: graph))
        #expect(await Facebook.Graph.API.Laws.answers(Facebook.Graph.Pages.List.self, .init(fields: .all, limit: 1, access: token), at: pages, as: graph))
    }

    @Test
    func `the recording double of the root records each call as the root's call`() async throws {
        let recording = Interface.Recording<Facebook.Graph.API.Call>()
        let graph = Facebook.Graph.API(answering: Interface.Recorded(Facebook.Graph.API.holding(pages: [.invented(1)]), in: recording))
        let token = try bearer("t")

        _ = try await graph.pages.retrieve(id: "page_1", fields: [.id], access: token)

        #expect(recording.calls == [.pages(.retrieve(id: "page_1", fields: [.id], access: token))])
    }
}
