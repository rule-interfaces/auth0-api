public import Auth0_Types_1
public import Auth0_Types_3
public import JSON

extension Auth0 {
    public enum CreateFlowsVaultConnectionMailchimp: Hashable, Sendable, JSON.Coded {
        indirect case createFlowsVaultConnectionMailchimpApiKey(Auth0.CreateFlowsVaultConnectionMailchimpApiKey)
        indirect case createFlowsVaultConnectionMailchimpOauthCode(Auth0.CreateFlowsVaultConnectionMailchimpOauthCode)
        indirect case createFlowsVaultConnectionMailchimpUninitialized(Auth0.CreateFlowsVaultConnectionMailchimpUninitialized)
        case other(JSON)
    }
}

extension Auth0.CreateFlowsVaultConnectionMailchimp {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["app_id"] == .string("MAILCHIMP") {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionMailchimpApiKey(try Auth0.CreateFlowsVaultConnectionMailchimpApiKey.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["app_id"] == .string("MAILCHIMP") {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionMailchimpOauthCode(try Auth0.CreateFlowsVaultConnectionMailchimpOauthCode.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["app_id"] == .string("MAILCHIMP") {
                    return .createFlowsVaultConnectionMailchimpUninitialized(try Auth0.CreateFlowsVaultConnectionMailchimpUninitialized.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createFlowsVaultConnectionMailchimpApiKey(let value): try Auth0.CreateFlowsVaultConnectionMailchimpApiKey.coder.json(value)
                case .createFlowsVaultConnectionMailchimpOauthCode(let value): try Auth0.CreateFlowsVaultConnectionMailchimpOauthCode.coder.json(value)
                case .createFlowsVaultConnectionMailchimpUninitialized(let value): try Auth0.CreateFlowsVaultConnectionMailchimpUninitialized.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
