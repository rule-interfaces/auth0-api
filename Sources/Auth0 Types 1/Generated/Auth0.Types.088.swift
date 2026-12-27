public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientAddonSalesforce: Hashable, Sendable, JSON.Coded {
        public var entityId: String?
        @Rest
        public var additional: [String: JSON]

        public init(entityId: String? = nil, additional: [String: JSON] = [:]) {
            self.entityId = entityId
            self.additional = additional
        }
    }
}
