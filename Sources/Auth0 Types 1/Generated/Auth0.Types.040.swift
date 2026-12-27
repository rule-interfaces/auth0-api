public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateVerificationEmailResponseContent: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var type: String
        public var id: String
        public var createdAt: String?
        @Rest
        public var additional: [String: JSON]

        public init(status: String, type: String, id: String, createdAt: String? = nil, additional: [String: JSON] = [:]) {
            self.status = status
            self.type = type
            self.id = id
            self.createdAt = createdAt
            self.additional = additional
        }
    }
}
