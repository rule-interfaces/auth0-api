#if HTTPClient
    public import Auth0
    public import Domain
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    public import IETF_RFC_9110

    extension Auth0 {
        public static func origin(of tenant: Domain) throws(IETF.RFC.`3986`.Error) -> IETF.RFC.`3986`.URI {
            try IETF.RFC.`3986`.URI("https://\(tenant.name)")
        }

        public static func client(
            at origin: IETF.RFC.`3986`.URI,
            token: Auth0.Token,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            try client.origin(origin).bearer(token: token.description)
        }
    }
#endif
