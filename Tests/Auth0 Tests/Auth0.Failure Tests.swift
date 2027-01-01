import Auth0
import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import Testing

#if HTTPClient
    import HTTP_Client
    import HTTP_Client_Interface
#endif

@Suite struct `Auth0.Failure Tests` {}

extension `Auth0.Failure Tests` {
    @Test
    func `a reply that cannot be read fails as unreadable`() async {
        let api = Auth0.API(sending: { _ in
            HTTP.Router.Response(status: .ok, headers: [], content: "Bad Gateway".utf8.map(Byte.init(bitPattern:)))
        })

        await #expect(throws: Auth0.Failure.unreadable) {
            _ = try await Auth0.Path(api).roles("rol_1").get()
        }
    }

    #if HTTPClient
        @Test
        func `a call that reaches no server fails as unreachable`() async {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in throw .unreachable }

            await #expect(throws: Auth0.Failure.unreachable) {
                _ = try await Auth0.Path(Auth0.API(over: network)).roles("rol_1").get()
            }
        }
    #endif
}
