public import Auth0_Types_1
public import Auth0_Types_5
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionAuth0SendEmail: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Auth0.FlowActionAuth0SendEmail.TypeValue
        public let action: Auth0.FlowActionAuth0SendEmail.Action
        public var params: Auth0.FlowActionAuth0SendEmailParams
        public var alias: String?
        public var allowFailure: Bool?
        public var maskOutput: Bool?

        public init(id: String, params: Auth0.FlowActionAuth0SendEmailParams, alias: String? = nil, allowFailure: Bool? = nil, maskOutput: Bool? = nil) {
            self.id = id
            self.params = params
            self.alias = alias
            self.allowFailure = allowFailure
            self.maskOutput = maskOutput
            self.type = .auth0
            self.action = .sendEmail
        }

        private init(
            id: String,
            type: Auth0.FlowActionAuth0SendEmail.TypeValue,
            action: Auth0.FlowActionAuth0SendEmail.Action,
            params: Auth0.FlowActionAuth0SendEmailParams,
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

extension Auth0.FlowActionAuth0SendEmail.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.FlowActionAuth0SendEmail.Action {
    public var description: String { rawValue }
}

extension Auth0.FlowActionAuth0SendEmail {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case auth0 = "AUTH0"
    }
}

extension Auth0.FlowActionAuth0SendEmail {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendEmail = "SEND_EMAIL"
    }
}
