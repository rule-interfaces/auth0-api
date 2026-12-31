public import Auth0_Types_1
public import Auth0_Types_3
public import JSON

extension Auth0 {
    public enum CreateFlowsVaultConnectionSalesforce: Hashable, Sendable, JSON.Coded {
        indirect case createFlowsVaultConnectionSalesforceOauthCode(Auth0.CreateFlowsVaultConnectionSalesforceOauthCode)
        indirect case createFlowsVaultConnectionSalesforceUninitialized(Auth0.CreateFlowsVaultConnectionSalesforceUninitialized)
        case other(JSON)
    }
}

extension Auth0.CreateFlowsVaultConnectionSalesforce {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["app_id"] == .string("SALESFORCE") {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionSalesforceOauthCode(try Auth0.CreateFlowsVaultConnectionSalesforceOauthCode.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["app_id"] == .string("SALESFORCE") {
                    return .createFlowsVaultConnectionSalesforceUninitialized(try Auth0.CreateFlowsVaultConnectionSalesforceUninitialized.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createFlowsVaultConnectionSalesforceOauthCode(let value): try Auth0.CreateFlowsVaultConnectionSalesforceOauthCode.coder.json(value)
                case .createFlowsVaultConnectionSalesforceUninitialized(let value): try Auth0.CreateFlowsVaultConnectionSalesforceUninitialized.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
