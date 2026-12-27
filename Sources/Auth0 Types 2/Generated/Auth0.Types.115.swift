public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetUniversalLoginTemplate: Hashable, Sendable, JSON.Coded {
        public var body: String?

        public init(body: String? = nil) {
            self.body = body
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandingColors: Hashable, Sendable, JSON.Coded {
        public var primary: String?
        public var pageBackground: Auth0.BrandingPageBackground?

        public init(primary: String? = nil, pageBackground: Auth0.BrandingPageBackground? = nil) {
            self.primary = primary
            self.pageBackground = pageBackground
        }
    }
}
