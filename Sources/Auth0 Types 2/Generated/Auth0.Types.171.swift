public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationConnectionInformation: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var strategy: String?
        @Rest
        public var additional: [String: JSON]

        public init(name: String? = nil, strategy: String? = nil, additional: [String: JSON] = [:]) {
            self.name = name
            self.strategy = strategy
            self.additional = additional
        }
    }
}
