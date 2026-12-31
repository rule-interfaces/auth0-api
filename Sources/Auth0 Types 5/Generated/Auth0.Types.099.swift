public import Auth0_Types_1
public import Auth0_Types_3
public import JSON

extension Auth0 {
    public enum CreateFlowsVaultConnectionMailjet: Hashable, Sendable, JSON.Coded {
        indirect case createFlowsVaultConnectionMailjetApiKey(Auth0.CreateFlowsVaultConnectionMailjetApiKey)
        indirect case createFlowsVaultConnectionMailjetUninitialized(Auth0.CreateFlowsVaultConnectionMailjetUninitialized)
        case other(JSON)
    }
}

extension Auth0.CreateFlowsVaultConnectionMailjet {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["app_id"] == .string("MAILJET") {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionMailjetApiKey(try Auth0.CreateFlowsVaultConnectionMailjetApiKey.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["app_id"] == .string("MAILJET") {
                    return .createFlowsVaultConnectionMailjetUninitialized(try Auth0.CreateFlowsVaultConnectionMailjetUninitialized.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createFlowsVaultConnectionMailjetApiKey(let value): try Auth0.CreateFlowsVaultConnectionMailjetApiKey.coder.json(value)
                case .createFlowsVaultConnectionMailjetUninitialized(let value): try Auth0.CreateFlowsVaultConnectionMailjetUninitialized.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
