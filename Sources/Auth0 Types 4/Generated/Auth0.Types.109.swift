public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionZapierTriggerWebhook: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Auth0.FlowActionZapierTriggerWebhook.TypeValue
        public let action: Auth0.FlowActionZapierTriggerWebhook.Action
        public var params: Auth0.FlowActionZapierTriggerWebhookParams
        public var alias: String?
        public var allowFailure: Bool?
        public var maskOutput: Bool?

        public init(id: String, params: Auth0.FlowActionZapierTriggerWebhookParams, alias: String? = nil, allowFailure: Bool? = nil, maskOutput: Bool? = nil) {
            self.id = id
            self.params = params
            self.alias = alias
            self.allowFailure = allowFailure
            self.maskOutput = maskOutput
            self.type = .zapier
            self.action = .triggerWebhook
        }

        private init(
            id: String,
            type: Auth0.FlowActionZapierTriggerWebhook.TypeValue,
            action: Auth0.FlowActionZapierTriggerWebhook.Action,
            params: Auth0.FlowActionZapierTriggerWebhookParams,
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

extension Auth0.FlowActionZapierTriggerWebhook.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.FlowActionZapierTriggerWebhook.Action {
    public var description: String { rawValue }
}

extension Auth0.FlowActionZapierTriggerWebhook {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case zapier = "ZAPIER"
    }
}

extension Auth0.FlowActionZapierTriggerWebhook {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case triggerWebhook = "TRIGGER_WEBHOOK"
    }
}
