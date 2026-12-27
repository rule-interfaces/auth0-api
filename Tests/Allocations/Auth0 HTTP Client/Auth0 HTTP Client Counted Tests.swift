#if (os(macOS) || os(Linux)) && !DEBUG
    import Auth0
    import Auth0_HTTP_Client
    import Benchmark
    import Domain
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Testing

    extension Allocations {
        @Test
        func `Client with the token`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .init(200), headers: [], content: [])
            }
            let token: Auth0.Token = "token"
            do throws(any Swift.Error) {
                let origin = try Auth0.origin(of: Domain("tenant.eu.auth0.com"))
                Self.record("Auth0.client(at:token:over:)", expected: 14) {
                    do throws(IETF.RFC.`9110`.Field.Error) {
                        Benchmark.consume(try Auth0.client(at: origin, token: token, over: network))
                    } catch {}
                }
            } catch {
                Issue.record(error)
            }
        }
    }
#endif
