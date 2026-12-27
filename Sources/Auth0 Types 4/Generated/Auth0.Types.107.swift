public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionMailjetSendEmail: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Auth0.FlowActionMailjetSendEmail.TypeValue
        public let action: Auth0.FlowActionMailjetSendEmail.Action
        public var params: Auth0.FlowActionMailjetSendEmailParams
        public var alias: String?
        public var allowFailure: Bool?
        public var maskOutput: Bool?

        public init(id: String, params: Auth0.FlowActionMailjetSendEmailParams, alias: String? = nil, allowFailure: Bool? = nil, maskOutput: Bool? = nil) {
            self.id = id
            self.params = params
            self.alias = alias
            self.allowFailure = allowFailure
            self.maskOutput = maskOutput
            self.type = .mailjet
            self.action = .sendEmail
        }

        private init(
            id: String,
            type: Auth0.FlowActionMailjetSendEmail.TypeValue,
            action: Auth0.FlowActionMailjetSendEmail.Action,
            params: Auth0.FlowActionMailjetSendEmailParams,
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

extension Auth0.FlowActionMailjetSendEmail.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.FlowActionMailjetSendEmail.Action {
    public var description: String { rawValue }
}

extension Auth0.FlowActionMailjetSendEmail {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mailjet = "MAILJET"
    }
}

extension Auth0.FlowActionMailjetSendEmail {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendEmail = "SEND_EMAIL"
    }
}
