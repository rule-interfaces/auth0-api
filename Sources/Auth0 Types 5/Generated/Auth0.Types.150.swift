public import Auth0_Types_1
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionFlowReturnJson: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Auth0.FlowActionFlowReturnJson.TypeValue
        public let action: Auth0.FlowActionFlowReturnJson.Action
        public var params: Auth0.FlowActionFlowReturnJsonParams
        public var alias: String?
        public var allowFailure: Bool?
        public var maskOutput: Bool?

        public init(id: String, params: Auth0.FlowActionFlowReturnJsonParams, alias: String? = nil, allowFailure: Bool? = nil, maskOutput: Bool? = nil) {
            self.id = id
            self.params = params
            self.alias = alias
            self.allowFailure = allowFailure
            self.maskOutput = maskOutput
            self.type = .flow
            self.action = .returnJson
        }

        private init(
            id: String,
            type: Auth0.FlowActionFlowReturnJson.TypeValue,
            action: Auth0.FlowActionFlowReturnJson.Action,
            params: Auth0.FlowActionFlowReturnJsonParams,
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

extension Auth0.FlowActionFlowReturnJson.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.FlowActionFlowReturnJson.Action {
    public var description: String { rawValue }
}

extension Auth0.FlowActionFlowReturnJson {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flow = "FLOW"
    }
}

extension Auth0.FlowActionFlowReturnJson {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case returnJson = "RETURN_JSON"
    }
}
