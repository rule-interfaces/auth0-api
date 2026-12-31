public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionZapierTriggerWebhookParams: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var method: Auth0.FlowActionZapierTriggerWebhookParams.Method?
        @Rest
        public var additional: [String: JSON]

        public init(connectionId: String, method: Auth0.FlowActionZapierTriggerWebhookParams.Method? = nil, additional: [String: JSON] = [:]) {
            self.connectionId = connectionId
            self.method = method
            self.additional = additional
        }
    }
}

extension Auth0.FlowActionZapierTriggerWebhookParams.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET": .get
            case "POST": .post
            case "PUT": .put
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "GET"
        case .post: "POST"
        case .put: "PUT"
        case .other(let value): value
        }
    }
}

extension Auth0.FlowActionZapierTriggerWebhookParams {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case put
        case other(String)
    }
}
