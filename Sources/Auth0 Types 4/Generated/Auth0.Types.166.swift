public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionGoogleSheetsAddRowParams: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var spreadsheetId: String
        public var sheetId: Auth0.FlowActionGoogleSheetsAddRowParamsSheetId?
        public var values: [String?]?

        public init(connectionId: String, spreadsheetId: String, sheetId: Auth0.FlowActionGoogleSheetsAddRowParamsSheetId? = nil, values: [String?]? = nil) {
            self.connectionId = connectionId
            self.spreadsheetId = spreadsheetId
            self.sheetId = sheetId
            self.values = values
        }
    }
}
