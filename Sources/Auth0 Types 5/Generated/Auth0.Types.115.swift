public import Auth0_Types_1
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionHttpSendRequest: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Auth0.FlowActionHttpSendRequest.TypeValue
        public let action: Auth0.FlowActionHttpSendRequest.Action
        public var params: Auth0.FlowActionHttpSendRequestParams
        public var alias: String?
        public var allowFailure: Bool?
        public var maskOutput: Bool?

        public init(id: String, params: Auth0.FlowActionHttpSendRequestParams, alias: String? = nil, allowFailure: Bool? = nil, maskOutput: Bool? = nil) {
            self.id = id
            self.params = params
            self.alias = alias
            self.allowFailure = allowFailure
            self.maskOutput = maskOutput
            self.type = .http
            self.action = .sendRequest
        }

        private init(
            id: String,
            type: Auth0.FlowActionHttpSendRequest.TypeValue,
            action: Auth0.FlowActionHttpSendRequest.Action,
            params: Auth0.FlowActionHttpSendRequestParams,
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

extension Auth0.FlowActionHttpSendRequest.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.FlowActionHttpSendRequest.Action {
    public var description: String { rawValue }
}

extension Auth0.FlowActionHttpSendRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case http = "HTTP"
    }
}

extension Auth0.FlowActionHttpSendRequest {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendRequest = "SEND_REQUEST"
    }
}
