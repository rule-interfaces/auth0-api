public import Auth0_Types_1
public import Auth0_Types_3
public import JSON

extension Auth0 {
    public enum CreateFlowsVaultConnectionClearbit: Hashable, Sendable, JSON.Coded {
        indirect case createFlowsVaultConnectionClearbitApiKey(Auth0.CreateFlowsVaultConnectionClearbitApiKey)
        indirect case createFlowsVaultConnectionClearbitUninitialized(Auth0.CreateFlowsVaultConnectionClearbitUninitialized)
        case other(JSON)
    }
}

extension Auth0.CreateFlowsVaultConnectionClearbit {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["app_id"] == .string("CLEARBIT") {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionClearbitApiKey(try Auth0.CreateFlowsVaultConnectionClearbitApiKey.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["app_id"] == .string("CLEARBIT") {
                    return .createFlowsVaultConnectionClearbitUninitialized(try Auth0.CreateFlowsVaultConnectionClearbitUninitialized.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createFlowsVaultConnectionClearbitApiKey(let value): try Auth0.CreateFlowsVaultConnectionClearbitApiKey.coder.json(value)
                case .createFlowsVaultConnectionClearbitUninitialized(let value): try Auth0.CreateFlowsVaultConnectionClearbitUninitialized.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
