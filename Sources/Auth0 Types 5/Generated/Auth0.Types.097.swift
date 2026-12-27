public import Auth0_Types_1
public import Auth0_Types_3
public import JSON

extension Auth0 {
    public enum CreateFlowsVaultConnectionHubspot: Hashable, Sendable, JSON.Coded {
        indirect case createFlowsVaultConnectionHubspotApiKey(Auth0.CreateFlowsVaultConnectionHubspotApiKey)
        indirect case createFlowsVaultConnectionHubspotOauthCode(Auth0.CreateFlowsVaultConnectionHubspotOauthCode)
        indirect case createFlowsVaultConnectionHubspotUninitialized(Auth0.CreateFlowsVaultConnectionHubspotUninitialized)
        case other(JSON)
    }
}

extension Auth0.CreateFlowsVaultConnectionHubspot {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["app_id"] == .string("HUBSPOT") {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionHubspotApiKey(try Auth0.CreateFlowsVaultConnectionHubspotApiKey.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["app_id"] == .string("HUBSPOT") {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionHubspotOauthCode(try Auth0.CreateFlowsVaultConnectionHubspotOauthCode.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["app_id"] == .string("HUBSPOT") {
                    return .createFlowsVaultConnectionHubspotUninitialized(try Auth0.CreateFlowsVaultConnectionHubspotUninitialized.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createFlowsVaultConnectionHubspotApiKey(let value): try Auth0.CreateFlowsVaultConnectionHubspotApiKey.coder.json(value)
                case .createFlowsVaultConnectionHubspotOauthCode(let value): try Auth0.CreateFlowsVaultConnectionHubspotOauthCode.coder.json(value)
                case .createFlowsVaultConnectionHubspotUninitialized(let value): try Auth0.CreateFlowsVaultConnectionHubspotUninitialized.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
