public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionClearbitFindCompany: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Auth0.FlowActionClearbitFindCompany.TypeValue
        public let action: Auth0.FlowActionClearbitFindCompany.Action
        public var params: Auth0.FlowActionClearbitFindCompanyParams
        public var alias: String?
        public var allowFailure: Bool?
        public var maskOutput: Bool?

        public init(id: String, params: Auth0.FlowActionClearbitFindCompanyParams, alias: String? = nil, allowFailure: Bool? = nil, maskOutput: Bool? = nil) {
            self.id = id
            self.params = params
            self.alias = alias
            self.allowFailure = allowFailure
            self.maskOutput = maskOutput
            self.type = .clearbit
            self.action = .findCompany
        }

        private init(
            id: String,
            type: Auth0.FlowActionClearbitFindCompany.TypeValue,
            action: Auth0.FlowActionClearbitFindCompany.Action,
            params: Auth0.FlowActionClearbitFindCompanyParams,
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

extension Auth0.FlowActionClearbitFindCompany.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.FlowActionClearbitFindCompany.Action {
    public var description: String { rawValue }
}

extension Auth0.FlowActionClearbitFindCompany {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clearbit = "CLEARBIT"
    }
}

extension Auth0.FlowActionClearbitFindCompany {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case findCompany = "FIND_COMPANY"
    }
}
