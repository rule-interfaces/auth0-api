public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetJobGenericErrorResponseContent: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var type: String
        public var id: String
        public var createdAt: String?
        public var connectionId: String?
        public var statusDetails: String?
        @Rest
        public var additional: [String: JSON]

        public init(status: String, type: String, id: String, createdAt: String? = nil, connectionId: String? = nil, statusDetails: String? = nil, additional: [String: JSON] = [:]) {
            self.status = status
            self.type = type
            self.id = id
            self.createdAt = createdAt
            self.connectionId = connectionId
            self.statusDetails = statusDetails
            self.additional = additional
        }
    }
}
