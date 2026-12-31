public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionBigqueryInsertRowsParams: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var datasetId: String
        public var tableId: String
        public var data: JSON?

        public init(connectionId: String, datasetId: String, tableId: String, data: JSON? = nil) {
            self.connectionId = connectionId
            self.datasetId = datasetId
            self.tableId = tableId
            self.data = data
        }
    }
}
