import Facebook
import Facebook_Test_Support
import Facebook_Threads
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_3986
import IETF_RFC_9110
import Interface
import Testing

extension Facebook.Threads.API {
    @Suite
    struct Test {
        @Suite
        struct Unit {}

        @Suite
        struct Integration {}
    }
}

extension Facebook.Threads.API.Test.Unit {
    @Test
    func `the three token calls stand at the host's root`() throws {
        let credential = Facebook.Credential(id: "app", secret: "secret")
        let redirect = IETF.RFC.`3986`.URI(unchecked: "https://example.com/back")
        let code = Facebook.Threads.API.Call.tokens(.token(.code("abc#_", redirect: redirect, credential: credential)))
        let exchange = Facebook.Threads.API.Call.tokens(.exchange(.exchange("short", credential: credential)))
        let refresh = Facebook.Threads.API.Call.tokens(.refresh(.refresh("long")))

        let coded = try Facebook.Threads.API.router.request(for: code)
        #expect(coded.method == .post)
        #expect(coded.target.reference == "/oauth/access_token")
        #expect(
            text(coded.content)
                == "client_id=app&client_secret=secret&code=abc&grant_type=authorization_code&redirect_uri=https%3A%2F%2Fexample.com%2Fback"
        )
        #expect(
            try Facebook.Threads.API.router.request(for: exchange).target.reference
                == "/access_token?client_secret=secret&grant_type=th_exchange_token&access_token=short"
        )
        #expect(
            try Facebook.Threads.API.router.request(for: refresh).target.reference
                == "/refresh_access_token?grant_type=th_refresh_token&access_token=long"
        )
        #expect(try Facebook.Threads.API.Laws.reads(code))
        #expect(try Facebook.Threads.API.Laws.reads(exchange))
        #expect(try Facebook.Threads.API.Laws.reads(refresh))
    }

    @Test
    func `the profile, a container and a post are read under the version`() throws {
        let token = try bearer("t")
        let calls: [(Facebook.Threads.API.Call, String)] = [
            (.profiles(.me(fields: .all, access: token)), "/v1.0/me?fields=id,username"),
            (.containers(.retrieve(id: "4", fields: .all, access: token)), "/v1.0/4?fields=id,status,error_message"),
            (.posts(.retrieve(id: "5", fields: .all, access: token)), "/v1.0/5?fields=id,permalink"),
        ]
        for (call, target) in calls {
            let request = try Facebook.Threads.API.router.request(for: call)
            #expect(request.method == .get)
            #expect(request.target.reference == target)
            #expect(request.headers[.authorization].first?.text == "Bearer t")
            #expect(try Facebook.Threads.API.Laws.reads(call))
        }
    }

    @Test
    func `a Threads container is made and published as forms on the profile`() throws {
        let video = IETF.RFC.`3986`.URI(unchecked: "https://example.com/film.mp4")
        let create = Facebook.Threads.API.Call.containers(.create(profile: "7", .video(video, text: "A film"), access: try bearer("t")))
        let publish = Facebook.Threads.API.Call.containers(.publish(profile: "7", Facebook.Creation(container: "4"), access: try bearer("t")))

        let created = try Facebook.Threads.API.router.request(for: create)
        #expect(created.method == .post)
        #expect(created.target.reference == "/v1.0/7/threads")
        #expect(text(created.content) == "media_type=VIDEO&video_url=https%3A%2F%2Fexample.com%2Ffilm.mp4&text=A+film")
        let published = try Facebook.Threads.API.router.request(for: publish)
        #expect(published.target.reference == "/v1.0/7/threads_publish")
        #expect(text(published.content) == "creation_id=4")
        #expect(try Facebook.Threads.API.Laws.reads(create))
        #expect(try Facebook.Threads.API.Laws.reads(publish))
    }

    @Test
    func `the consent is Threads' authorization with the scopes joined`() throws {
        let redirect = IETF.RFC.`3986`.URI(unchecked: "https://example.com/back")
        let consent = Facebook.Threads.Consent(credential: .init(id: "app", secret: "s"), redirect: redirect, scopes: ["a", "b"], state: "x")

        #expect(
            try consent.address.value
                == "https://threads.com/oauth/authorize?client_id=app&redirect_uri=https%3A%2F%2Fexample.com%2Fback&scope=a%2Cb&response_type=code&state=x"
        )
    }
}

extension Facebook.Threads.API.Test.Integration {
    @Test
    func `the root built over the served fake answers each call as the implementation does`() async throws {
        let threads = Facebook.Threads.API(sending: Facebook.Threads.API.served(.holding(profile: .invented(1), posts: [.invented(1)])))
        let token = try bearer("t")
        let credential = Facebook.Credential(id: "app", secret: "s")
        let redirect = IETF.RFC.`3986`.URI(unchecked: "https://example.com/back")

        #expect(try await threads.tokens.token(.code("abc", redirect: redirect, credential: credential)).access == "short-abc")
        #expect(try await threads.tokens.exchange(.exchange("short", credential: credential)).access == "long-short")
        #expect(try await threads.tokens.refresh(.refresh("long")).lifetime == 5_184_000)
        #expect(try await threads.profiles.me(fields: .all, access: token) == .invented(1))
        let video = IETF.RFC.`3986`.URI(unchecked: "https://example.com/film.mp4")
        let container = try await threads.containers.create(profile: "profile_1", .video(video, text: "A film"), access: token).id
        #expect(try await threads.containers.retrieve(id: container, fields: .all, access: token).status == "FINISHED")
        #expect(try await threads.containers.publish(profile: "profile_1", .init(container: container), access: token).id == "post_container_profile_1")
        #expect(try await threads.posts.retrieve(id: "post_1", fields: .all, access: token) == .invented(1))
        await #expect(throws: Facebook.Failure.missing) {
            try await threads.posts.retrieve(id: "post_9", fields: .all, access: token)
        }
    }

    @Test
    func `a call sent through the answer equals the implementation called directly`() async throws {
        let threads = Facebook.Threads.API.holding(profile: .invented(1), posts: [.invented(1)])
        let posts = Interface.Path<Facebook.Threads.API, Facebook.Threads.API>.root.appending(Facebook.Threads.API.Structure.posts.self)
        let token = try bearer("t")

        #expect(await Facebook.Threads.API.Laws.answers(Facebook.Threads.Posts.Retrieve.self, .init(id: "post_1", fields: .all, access: token), at: posts, as: threads))
        #expect(await Facebook.Threads.API.Laws.answers(Facebook.Threads.Posts.Retrieve.self, .init(id: "post_9", fields: .all, access: token), at: posts, as: threads))
    }
}
