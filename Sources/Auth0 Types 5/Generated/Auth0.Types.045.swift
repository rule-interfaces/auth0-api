public import Auth0_Types_1
public import Auth0_Types_3
public import JSON

extension Auth0 {
    public enum CreateLogStreamRequestContent: Hashable, Sendable, JSON.Coded {
        indirect case createLogStreamHttpRequestBody(Auth0.CreateLogStreamHttpRequestBody)
        indirect case createLogStreamEventBridgeRequestBody(Auth0.CreateLogStreamEventBridgeRequestBody)
        indirect case createLogStreamEventGridRequestBody(Auth0.CreateLogStreamEventGridRequestBody)
        indirect case createLogStreamDatadogRequestBody(Auth0.CreateLogStreamDatadogRequestBody)
        indirect case createLogStreamSplunkRequestBody(Auth0.CreateLogStreamSplunkRequestBody)
        indirect case createLogStreamSumoRequestBody(Auth0.CreateLogStreamSumoRequestBody)
        indirect case createLogStreamSegmentRequestBody(Auth0.CreateLogStreamSegmentRequestBody)
        indirect case createLogStreamMixpanelRequestBody(Auth0.CreateLogStreamMixpanelRequestBody)
        case other(JSON)
    }
}

extension Auth0.CreateLogStreamRequestContent {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("http") { return .createLogStreamHttpRequestBody(try Auth0.CreateLogStreamHttpRequestBody.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("eventbridge") { return .createLogStreamEventBridgeRequestBody(try Auth0.CreateLogStreamEventBridgeRequestBody.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("eventgrid") { return .createLogStreamEventGridRequestBody(try Auth0.CreateLogStreamEventGridRequestBody.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("datadog") { return .createLogStreamDatadogRequestBody(try Auth0.CreateLogStreamDatadogRequestBody.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("splunk") { return .createLogStreamSplunkRequestBody(try Auth0.CreateLogStreamSplunkRequestBody.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("sumo") { return .createLogStreamSumoRequestBody(try Auth0.CreateLogStreamSumoRequestBody.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("segment") { return .createLogStreamSegmentRequestBody(try Auth0.CreateLogStreamSegmentRequestBody.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mixpanel") { return .createLogStreamMixpanelRequestBody(try Auth0.CreateLogStreamMixpanelRequestBody.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createLogStreamHttpRequestBody(let value): try Auth0.CreateLogStreamHttpRequestBody.coder.json(value)
                case .createLogStreamEventBridgeRequestBody(let value): try Auth0.CreateLogStreamEventBridgeRequestBody.coder.json(value)
                case .createLogStreamEventGridRequestBody(let value): try Auth0.CreateLogStreamEventGridRequestBody.coder.json(value)
                case .createLogStreamDatadogRequestBody(let value): try Auth0.CreateLogStreamDatadogRequestBody.coder.json(value)
                case .createLogStreamSplunkRequestBody(let value): try Auth0.CreateLogStreamSplunkRequestBody.coder.json(value)
                case .createLogStreamSumoRequestBody(let value): try Auth0.CreateLogStreamSumoRequestBody.coder.json(value)
                case .createLogStreamSegmentRequestBody(let value): try Auth0.CreateLogStreamSegmentRequestBody.coder.json(value)
                case .createLogStreamMixpanelRequestBody(let value): try Auth0.CreateLogStreamMixpanelRequestBody.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
