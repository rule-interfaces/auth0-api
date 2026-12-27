public import Auth0_Types_1
public import Auth0_Types_3
public import JSON

extension Auth0 {
    public enum CreateFlowsVaultConnectionDocusign: Hashable, Sendable, JSON.Coded {
        indirect case createFlowsVaultConnectionDocusignOauthCode(Auth0.CreateFlowsVaultConnectionDocusignOauthCode)
        indirect case createFlowsVaultConnectionDocusignUninitialized(Auth0.CreateFlowsVaultConnectionDocusignUninitialized)
        case other(JSON)
    }
}

extension Auth0.CreateFlowsVaultConnectionDocusign {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["app_id"] == .string("DOCUSIGN") {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionDocusignOauthCode(try Auth0.CreateFlowsVaultConnectionDocusignOauthCode.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["app_id"] == .string("DOCUSIGN") {
                    return .createFlowsVaultConnectionDocusignUninitialized(try Auth0.CreateFlowsVaultConnectionDocusignUninitialized.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createFlowsVaultConnectionDocusignOauthCode(let value): try Auth0.CreateFlowsVaultConnectionDocusignOauthCode.coder.json(value)
                case .createFlowsVaultConnectionDocusignUninitialized(let value): try Auth0.CreateFlowsVaultConnectionDocusignUninitialized.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
