public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserBlockIdentifier: Hashable, Sendable, JSON.Coded {
        public var identifier: String?
        public var ip: String?
        public var connection: String?
        @Rest
        public var additional: [String: JSON]

        public init(identifier: String? = nil, ip: String? = nil, connection: String? = nil, additional: [String: JSON] = [:]) {
            self.identifier = identifier
            self.ip = ip
            self.connection = connection
            self.additional = additional
        }
    }
}
