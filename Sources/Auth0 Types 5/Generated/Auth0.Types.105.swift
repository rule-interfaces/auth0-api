public import Auth0_Types_1
public import Auth0_Types_3
public import JSON

extension Auth0 {
    public enum CreateFlowsVaultConnectionTelegram: Hashable, Sendable, JSON.Coded {
        indirect case createFlowsVaultConnectionTelegramToken(Auth0.CreateFlowsVaultConnectionTelegramToken)
        indirect case createFlowsVaultConnectionTelegramUninitialized(Auth0.CreateFlowsVaultConnectionTelegramUninitialized)
        case other(JSON)
    }
}

extension Auth0.CreateFlowsVaultConnectionTelegram {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["app_id"] == .string("TELEGRAM") {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionTelegramToken(try Auth0.CreateFlowsVaultConnectionTelegramToken.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["app_id"] == .string("TELEGRAM") {
                    return .createFlowsVaultConnectionTelegramUninitialized(try Auth0.CreateFlowsVaultConnectionTelegramUninitialized.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createFlowsVaultConnectionTelegramToken(let value): try Auth0.CreateFlowsVaultConnectionTelegramToken.coder.json(value)
                case .createFlowsVaultConnectionTelegramUninitialized(let value): try Auth0.CreateFlowsVaultConnectionTelegramUninitialized.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
