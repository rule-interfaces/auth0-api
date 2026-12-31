public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionAirtableUpdateRecordParams: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var baseId: String
        public var tableName: String
        public var recordId: String
        public var fields: JSON?

        public init(connectionId: String, baseId: String, tableName: String, recordId: String, fields: JSON? = nil) {
            self.connectionId = connectionId
            self.baseId = baseId
            self.tableName = tableName
            self.recordId = recordId
            self.fields = fields
        }
    }
}
