public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateDefaultCanonicalDomainResponseContent: Hashable, Sendable, JSON.Coded {
        public var domain: String

        public init(domain: String) {
            self.domain = domain
        }
    }
}
