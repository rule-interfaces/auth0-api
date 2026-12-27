public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionClientMetadata: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        @Rest
        public var additional: [String: JSON]

        public init(clientId: String? = nil, additional: [String: JSON] = [:]) {
            self.clientId = clientId
            self.additional = additional
        }
    }
}
