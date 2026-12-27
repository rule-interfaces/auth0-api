#if HTTPClient
    import Auth0
    import Auth0_HTTP_Client
    import Byte
    import Domain
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Synchronization
    import Testing

    @Suite struct `Auth0 Tests` {}

    extension `Auth0 Tests` {
        @Test
        func `the client sends a whole request to the tenant, with the token`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                let reply = #"{"id":"rol_1","name":"editor","description":"Edits"}"#
                return HTTP.Router.Response(status: .ok, headers: [], content: reply.utf8.map(Byte.init(bitPattern:)))
            }
            let client = try Auth0.client(at: Auth0.origin(of: Domain("tenant.eu.auth0.com")), token: "token", over: network)
            _ = try await Auth0.Path(Auth0.API(over: client)).roles.create(name: "editor", description: "Edits")
            let request = try #require(asked.withLock { $0.first })

            #expect(request.method == .post)
            #expect(request.target.reference == "https://tenant.eu.auth0.com/api/v2/roles")
            #expect(request.headers[.authorization].map(\.text) == ["Bearer token"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(
                Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
                    == #"{"name":"editor","description":"Edits"}"#
            )
        }
    }
#endif
