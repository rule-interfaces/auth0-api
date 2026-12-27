public import Auth0_Types_1
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionGoogleSheetsAddRow: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Auth0.FlowActionGoogleSheetsAddRow.TypeValue
        public let action: Auth0.FlowActionGoogleSheetsAddRow.Action
        public var params: Auth0.FlowActionGoogleSheetsAddRowParams
        public var alias: String?
        public var allowFailure: Bool?
        public var maskOutput: Bool?

        public init(id: String, params: Auth0.FlowActionGoogleSheetsAddRowParams, alias: String? = nil, allowFailure: Bool? = nil, maskOutput: Bool? = nil) {
            self.id = id
            self.params = params
            self.alias = alias
            self.allowFailure = allowFailure
            self.maskOutput = maskOutput
            self.type = .googleSheets
            self.action = .addRow
        }

        private init(
            id: String,
            type: Auth0.FlowActionGoogleSheetsAddRow.TypeValue,
            action: Auth0.FlowActionGoogleSheetsAddRow.Action,
            params: Auth0.FlowActionGoogleSheetsAddRowParams,
            alias: String?,
            allowFailure: Bool?,
            maskOutput: Bool?
        ) {
            self.id = id
            self.type = type
            self.action = action
            self.params = params
            self.alias = alias
            self.allowFailure = allowFailure
            self.maskOutput = maskOutput
        }
    }
}

extension Auth0.FlowActionGoogleSheetsAddRow.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.FlowActionGoogleSheetsAddRow.Action {
    public var description: String { rawValue }
}

extension Auth0.FlowActionGoogleSheetsAddRow {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case googleSheets = "GOOGLE_SHEETS"
    }
}

extension Auth0.FlowActionGoogleSheetsAddRow {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case addRow = "ADD_ROW"
    }
}
