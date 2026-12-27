public import Auth0_Types_1
public import Auth0_Types_5
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionSlackPostMessage: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Auth0.FlowActionSlackPostMessage.TypeValue
        public let action: Auth0.FlowActionSlackPostMessage.Action
        public var params: Auth0.FlowActionSlackPostMessageParams
        public var alias: String?
        public var allowFailure: Bool?
        public var maskOutput: Bool?

        public init(id: String, params: Auth0.FlowActionSlackPostMessageParams, alias: String? = nil, allowFailure: Bool? = nil, maskOutput: Bool? = nil) {
            self.id = id
            self.params = params
            self.alias = alias
            self.allowFailure = allowFailure
            self.maskOutput = maskOutput
            self.type = .slack
            self.action = .postMessage
        }

        private init(
            id: String,
            type: Auth0.FlowActionSlackPostMessage.TypeValue,
            action: Auth0.FlowActionSlackPostMessage.Action,
            params: Auth0.FlowActionSlackPostMessageParams,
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

extension Auth0.FlowActionSlackPostMessage.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.FlowActionSlackPostMessage.Action {
    public var description: String { rawValue }
}

extension Auth0.FlowActionSlackPostMessage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case slack = "SLACK"
    }
}

extension Auth0.FlowActionSlackPostMessage {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postMessage = "POST_MESSAGE"
    }
}
