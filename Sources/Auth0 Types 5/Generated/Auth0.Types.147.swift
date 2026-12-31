public import Auth0_Types_1
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionAuth0SendRequest: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Auth0.FlowActionAuth0SendRequest.TypeValue
        public let action: Auth0.FlowActionAuth0SendRequest.Action
        public var params: Auth0.FlowActionAuth0SendRequestParams
        public var alias: String?
        public var allowFailure: Bool?
        public var maskOutput: Bool?

        public init(id: String, params: Auth0.FlowActionAuth0SendRequestParams, alias: String? = nil, allowFailure: Bool? = nil, maskOutput: Bool? = nil) {
            self.id = id
            self.params = params
            self.alias = alias
            self.allowFailure = allowFailure
            self.maskOutput = maskOutput
            self.type = .auth0
            self.action = .sendRequest
        }

        private init(
            id: String,
            type: Auth0.FlowActionAuth0SendRequest.TypeValue,
            action: Auth0.FlowActionAuth0SendRequest.Action,
            params: Auth0.FlowActionAuth0SendRequestParams,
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

extension Auth0.FlowActionAuth0SendRequest.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.FlowActionAuth0SendRequest.Action {
    public var description: String { rawValue }
}

extension Auth0.FlowActionAuth0SendRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case auth0 = "AUTH0"
    }
}

extension Auth0.FlowActionAuth0SendRequest {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendRequest = "SEND_REQUEST"
    }
}
