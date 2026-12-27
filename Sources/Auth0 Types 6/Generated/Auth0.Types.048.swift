public import Auth0_Types_1
public import Auth0_Types_4
public import Auth0_Types_5
public import JSON

extension Auth0 {
    public enum UpdateLogStreamResponseContent: Hashable, Sendable, JSON.Coded {
        indirect case logStreamHttpResponseSchema(Auth0.LogStreamHttpResponseSchema)
        indirect case logStreamEventBridgeResponseSchema(Auth0.LogStreamEventBridgeResponseSchema)
        indirect case logStreamEventGridResponseSchema(Auth0.LogStreamEventGridResponseSchema)
        indirect case logStreamDatadogResponseSchema(Auth0.LogStreamDatadogResponseSchema)
        indirect case logStreamSplunkResponseSchema(Auth0.LogStreamSplunkResponseSchema)
        indirect case logStreamSumoResponseSchema(Auth0.LogStreamSumoResponseSchema)
        indirect case logStreamSegmentResponseSchema(Auth0.LogStreamSegmentResponseSchema)
        indirect case logStreamMixpanelResponseSchema(Auth0.LogStreamMixpanelResponseSchema)
        case other(JSON)
    }
}

extension Auth0.UpdateLogStreamResponseContent {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .logStreamHttpResponseSchema(try Auth0.LogStreamHttpResponseSchema.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .logStreamEventBridgeResponseSchema(try Auth0.LogStreamEventBridgeResponseSchema.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .logStreamEventGridResponseSchema(try Auth0.LogStreamEventGridResponseSchema.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .logStreamDatadogResponseSchema(try Auth0.LogStreamDatadogResponseSchema.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .logStreamSplunkResponseSchema(try Auth0.LogStreamSplunkResponseSchema.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .logStreamSumoResponseSchema(try Auth0.LogStreamSumoResponseSchema.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .logStreamSegmentResponseSchema(try Auth0.LogStreamSegmentResponseSchema.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .logStreamMixpanelResponseSchema(try Auth0.LogStreamMixpanelResponseSchema.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .logStreamHttpResponseSchema(let value): try Auth0.LogStreamHttpResponseSchema.coder.json(value)
                case .logStreamEventBridgeResponseSchema(let value): try Auth0.LogStreamEventBridgeResponseSchema.coder.json(value)
                case .logStreamEventGridResponseSchema(let value): try Auth0.LogStreamEventGridResponseSchema.coder.json(value)
                case .logStreamDatadogResponseSchema(let value): try Auth0.LogStreamDatadogResponseSchema.coder.json(value)
                case .logStreamSplunkResponseSchema(let value): try Auth0.LogStreamSplunkResponseSchema.coder.json(value)
                case .logStreamSumoResponseSchema(let value): try Auth0.LogStreamSumoResponseSchema.coder.json(value)
                case .logStreamSegmentResponseSchema(let value): try Auth0.LogStreamSegmentResponseSchema.coder.json(value)
                case .logStreamMixpanelResponseSchema(let value): try Auth0.LogStreamMixpanelResponseSchema.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
