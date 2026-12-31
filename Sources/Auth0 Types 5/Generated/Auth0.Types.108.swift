public import Auth0_Types_1
public import Auth0_Types_3
public import JSON

extension Auth0 {
    public enum CreateFlowsVaultConnectionZapier: Hashable, Sendable, JSON.Coded {
        indirect case createFlowsVaultConnectionZapierWebhook(Auth0.CreateFlowsVaultConnectionZapierWebhook)
        indirect case createFlowsVaultConnectionZapierUninitialized(Auth0.CreateFlowsVaultConnectionZapierUninitialized)
        case other(JSON)
    }
}

extension Auth0.CreateFlowsVaultConnectionZapier {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["app_id"] == .string("ZAPIER") {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionZapierWebhook(try Auth0.CreateFlowsVaultConnectionZapierWebhook.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["app_id"] == .string("ZAPIER") {
                    return .createFlowsVaultConnectionZapierUninitialized(try Auth0.CreateFlowsVaultConnectionZapierUninitialized.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createFlowsVaultConnectionZapierWebhook(let value): try Auth0.CreateFlowsVaultConnectionZapierWebhook.coder.json(value)
                case .createFlowsVaultConnectionZapierUninitialized(let value): try Auth0.CreateFlowsVaultConnectionZapierUninitialized.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
