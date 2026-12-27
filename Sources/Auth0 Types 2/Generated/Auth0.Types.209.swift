public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionFlowDoNothing: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Auth0.FlowActionFlowDoNothing.TypeValue
        public let action: Auth0.FlowActionFlowDoNothing.Action
        public var alias: String?
        public var allowFailure: Bool?
        public var maskOutput: Bool?
        public var params: JSON?

        public init(id: String, alias: String? = nil, allowFailure: Bool? = nil, maskOutput: Bool? = nil, params: JSON? = nil) {
            self.id = id
            self.alias = alias
            self.allowFailure = allowFailure
            self.maskOutput = maskOutput
            self.params = params
            self.type = .flow
            self.action = .doNothing
        }

        private init(id: String, type: Auth0.FlowActionFlowDoNothing.TypeValue, action: Auth0.FlowActionFlowDoNothing.Action, alias: String?, allowFailure: Bool?, maskOutput: Bool?, params: JSON?) {
            self.id = id
            self.type = type
            self.action = action
            self.alias = alias
            self.allowFailure = allowFailure
            self.maskOutput = maskOutput
            self.params = params
        }
    }
}

extension Auth0.FlowActionFlowDoNothing.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.FlowActionFlowDoNothing.Action {
    public var description: String { rawValue }
}

extension Auth0.FlowActionFlowDoNothing {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flow = "FLOW"
    }
}

extension Auth0.FlowActionFlowDoNothing {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case doNothing = "DO_NOTHING"
    }
}
