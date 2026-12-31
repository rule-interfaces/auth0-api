public import Auth0_Types_1
public import Auth0_Types_5
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListSelfServiceProfilesPaginatedResponseContent: Hashable, Sendable, JSON.Coded {
        public var start: Double?
        public var limit: Double?
        public var total: Double?
        public var selfServiceProfiles: [Auth0.SelfServiceProfile]?

        public init(start: Double? = nil, limit: Double? = nil, total: Double? = nil, selfServiceProfiles: [Auth0.SelfServiceProfile]? = nil) {
            self.start = start
            self.limit = limit
            self.total = total
            self.selfServiceProfiles = selfServiceProfiles
        }
    }
}
