public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionEnabledClient: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        @Rest
        public var additional: [String: JSON]

        public init(clientId: String, additional: [String: JSON] = [:]) {
            self.clientId = clientId
            self.additional = additional
        }
    }
}
