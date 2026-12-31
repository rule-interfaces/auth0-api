public import Auth0_Types_1
public import JSON

extension Auth0 {
    public enum ConnectionUpstreamAdditionalProperties: Hashable, Sendable, JSON.Coded {
        indirect case connectionUpstreamAlias(Auth0.ConnectionUpstreamAlias)
        indirect case connectionUpstreamValue(Auth0.ConnectionUpstreamValue)
        case other(JSON)
    }
}

extension Auth0.ConnectionUpstreamAdditionalProperties {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .connectionUpstreamAlias(try Auth0.ConnectionUpstreamAlias.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .connectionUpstreamValue(try Auth0.ConnectionUpstreamValue.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .connectionUpstreamAlias(let value): try Auth0.ConnectionUpstreamAlias.coder.json(value)
                case .connectionUpstreamValue(let value): try Auth0.ConnectionUpstreamValue.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
