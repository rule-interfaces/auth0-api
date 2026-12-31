public import Auth0_Types_1
public import Auth0_Types_3
public import JSON

extension Auth0 {
    public enum CreateFlowsVaultConnectionTwilio: Hashable, Sendable, JSON.Coded {
        indirect case createFlowsVaultConnectionTwilioApiKey(Auth0.CreateFlowsVaultConnectionTwilioApiKey)
        indirect case createFlowsVaultConnectionTwilioUninitialized(Auth0.CreateFlowsVaultConnectionTwilioUninitialized)
        case other(JSON)
    }
}

extension Auth0.CreateFlowsVaultConnectionTwilio {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["app_id"] == .string("TWILIO") {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionTwilioApiKey(try Auth0.CreateFlowsVaultConnectionTwilioApiKey.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["app_id"] == .string("TWILIO") {
                    return .createFlowsVaultConnectionTwilioUninitialized(try Auth0.CreateFlowsVaultConnectionTwilioUninitialized.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createFlowsVaultConnectionTwilioApiKey(let value): try Auth0.CreateFlowsVaultConnectionTwilioApiKey.coder.json(value)
                case .createFlowsVaultConnectionTwilioUninitialized(let value): try Auth0.CreateFlowsVaultConnectionTwilioUninitialized.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
