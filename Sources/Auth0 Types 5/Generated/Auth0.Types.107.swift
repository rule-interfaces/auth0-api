public import Auth0_Types_1
public import Auth0_Types_3
public import JSON

extension Auth0 {
    public enum CreateFlowsVaultConnectionWhatsapp: Hashable, Sendable, JSON.Coded {
        indirect case createFlowsVaultConnectionWhatsappToken(Auth0.CreateFlowsVaultConnectionWhatsappToken)
        indirect case createFlowsVaultConnectionWhatsappUninitialized(Auth0.CreateFlowsVaultConnectionWhatsappUninitialized)
        case other(JSON)
    }
}

extension Auth0.CreateFlowsVaultConnectionWhatsapp {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["app_id"] == .string("WHATSAPP") {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionWhatsappToken(try Auth0.CreateFlowsVaultConnectionWhatsappToken.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["app_id"] == .string("WHATSAPP") {
                    return .createFlowsVaultConnectionWhatsappUninitialized(try Auth0.CreateFlowsVaultConnectionWhatsappUninitialized.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createFlowsVaultConnectionWhatsappToken(let value): try Auth0.CreateFlowsVaultConnectionWhatsappToken.coder.json(value)
                case .createFlowsVaultConnectionWhatsappUninitialized(let value): try Auth0.CreateFlowsVaultConnectionWhatsappUninitialized.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
