import Auth0
import Auth0_Test_Support
import Testing

@Suite struct `Auth0.API.Laws Tests` {}

extension `Auth0.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: Auth0.API.Call = .roles(.get(id: "rol_1"))
        let api = Auth0.API(sending: { request in
            guard request.target.reference == "/api/v2/roles/rol_1" else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: #"{"id":"rol_1","name":"editor"}"#.utf8.map(Byte.init(bitPattern:)))
        })

        #expect(try Auth0.API.router.request(for: call).target.reference == "/api/v2/roles/rol_1")
        #expect(try Auth0.API.Laws.reads(call))
        #expect(try await Auth0.Path(api).roles("rol_1").get().name == "editor")
    }
}
