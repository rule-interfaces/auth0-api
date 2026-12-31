public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionAirtableListRecordsParams: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var baseId: String
        public var tableName: String
        public var query: String?
        public var view: String?

        public init(connectionId: String, baseId: String, tableName: String, query: String? = nil, view: String? = nil) {
            self.connectionId = connectionId
            self.baseId = baseId
            self.tableName = tableName
            self.query = query
            self.view = view
        }
    }
}
