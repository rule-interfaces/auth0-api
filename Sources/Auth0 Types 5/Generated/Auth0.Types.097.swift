public import Auth0_Types_1
public import Auth0_Types_3
public import JSON

extension Auth0 {
    public enum CreateFlowsVaultConnectionJwt: Hashable, Sendable, JSON.Coded {
        indirect case createFlowsVaultConnectionJwtJwt(Auth0.CreateFlowsVaultConnectionJwtJwt)
        indirect case createFlowsVaultConnectionJwtUninitialized(Auth0.CreateFlowsVaultConnectionJwtUninitialized)
        case other(JSON)
    }
}

extension Auth0.CreateFlowsVaultConnectionJwt {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["app_id"] == .string("JWT") {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionJwtJwt(try Auth0.CreateFlowsVaultConnectionJwtJwt.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["app_id"] == .string("JWT") {
                    return .createFlowsVaultConnectionJwtUninitialized(try Auth0.CreateFlowsVaultConnectionJwtUninitialized.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createFlowsVaultConnectionJwtJwt(let value): try Auth0.CreateFlowsVaultConnectionJwtJwt.coder.json(value)
                case .createFlowsVaultConnectionJwtUninitialized(let value): try Auth0.CreateFlowsVaultConnectionJwtUninitialized.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
