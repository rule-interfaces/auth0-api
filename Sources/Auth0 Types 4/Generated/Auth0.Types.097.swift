public import Auth0_Types_1
public import Auth0_Types_3
public import JSON

extension Auth0 {
    public enum CreateFlowsVaultConnectionActivecampaign: Hashable, Sendable, JSON.Coded {
        indirect case createFlowsVaultConnectionActivecampaignApiKey(Auth0.CreateFlowsVaultConnectionActivecampaignApiKey)
        indirect case createFlowsVaultConnectionActivecampaignUninitialized(Auth0.CreateFlowsVaultConnectionActivecampaignUninitialized)
        case other(JSON)
    }
}

extension Auth0.CreateFlowsVaultConnectionActivecampaign {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["app_id"] == .string("ACTIVECAMPAIGN") {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionActivecampaignApiKey(try Auth0.CreateFlowsVaultConnectionActivecampaignApiKey.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["app_id"] == .string("ACTIVECAMPAIGN") {
                    return .createFlowsVaultConnectionActivecampaignUninitialized(try Auth0.CreateFlowsVaultConnectionActivecampaignUninitialized.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createFlowsVaultConnectionActivecampaignApiKey(let value): try Auth0.CreateFlowsVaultConnectionActivecampaignApiKey.coder.json(value)
                case .createFlowsVaultConnectionActivecampaignUninitialized(let value): try Auth0.CreateFlowsVaultConnectionActivecampaignUninitialized.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
