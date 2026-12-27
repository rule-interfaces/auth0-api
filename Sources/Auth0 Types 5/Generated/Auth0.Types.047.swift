public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_4
public import JSON

extension Auth0 {
    public enum LogStreamSinkPatch: Hashable, Sendable, JSON.Coded {
        indirect case logStreamHttpSink(Auth0.LogStreamHttpSink)
        indirect case logStreamDatadogSink(Auth0.LogStreamDatadogSink)
        indirect case logStreamSplunkSink(Auth0.LogStreamSplunkSink)
        indirect case logStreamSumoSink(Auth0.LogStreamSumoSink)
        indirect case logStreamSegmentSink(Auth0.LogStreamSegmentSink)
        indirect case logStreamMixpanelSinkPatch(Auth0.LogStreamMixpanelSinkPatch)
        case other(JSON)
    }
}

extension Auth0.LogStreamSinkPatch {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Auth0.has(json, ["splunkDomain", "splunkToken", "splunkPort", "splunkSecure"]) {
                    return .logStreamSplunkSink(try Auth0.LogStreamSplunkSink.coder.parse(json: json))
                }
                if json.isObject && Auth0.has(json, ["mixpanelRegion", "mixpanelProjectId", "mixpanelServiceAccountUsername"]) {
                    return .logStreamMixpanelSinkPatch(try Auth0.LogStreamMixpanelSinkPatch.coder.parse(json: json))
                }
                if json.isObject && Auth0.has(json, ["datadogApiKey", "datadogRegion"]) { return .logStreamDatadogSink(try Auth0.LogStreamDatadogSink.coder.parse(json: json)) }
                if json.isObject && Auth0.has(json, ["httpEndpoint"]) { return .logStreamHttpSink(try Auth0.LogStreamHttpSink.coder.parse(json: json)) }
                if json.isObject && Auth0.has(json, ["sumoSourceAddress"]) { return .logStreamSumoSink(try Auth0.LogStreamSumoSink.coder.parse(json: json)) }
                if json.isObject { return .logStreamSegmentSink(try Auth0.LogStreamSegmentSink.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .logStreamHttpSink(let value): try Auth0.LogStreamHttpSink.coder.json(value)
                case .logStreamDatadogSink(let value): try Auth0.LogStreamDatadogSink.coder.json(value)
                case .logStreamSplunkSink(let value): try Auth0.LogStreamSplunkSink.coder.json(value)
                case .logStreamSumoSink(let value): try Auth0.LogStreamSumoSink.coder.json(value)
                case .logStreamSegmentSink(let value): try Auth0.LogStreamSegmentSink.coder.json(value)
                case .logStreamMixpanelSinkPatch(let value): try Auth0.LogStreamMixpanelSinkPatch.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
