public import Auth0_Types_1
public import Auth0_Types_3
public import JSON

extension Auth0 {
    public enum CreateFlowsVaultConnectionAuth0: Hashable, Sendable, JSON.Coded {
        indirect case createFlowsVaultConnectionAuth0OauthApp(Auth0.CreateFlowsVaultConnectionAuth0OauthApp)
        indirect case createFlowsVaultConnectionAuth0Uninitialized(Auth0.CreateFlowsVaultConnectionAuth0Uninitialized)
        case other(JSON)
    }
}

extension Auth0.CreateFlowsVaultConnectionAuth0 {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["app_id"] == .string("AUTH0") {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionAuth0OauthApp(try Auth0.CreateFlowsVaultConnectionAuth0OauthApp.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["app_id"] == .string("AUTH0") {
                    return .createFlowsVaultConnectionAuth0Uninitialized(try Auth0.CreateFlowsVaultConnectionAuth0Uninitialized.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createFlowsVaultConnectionAuth0OauthApp(let value): try Auth0.CreateFlowsVaultConnectionAuth0OauthApp.coder.json(value)
                case .createFlowsVaultConnectionAuth0Uninitialized(let value): try Auth0.CreateFlowsVaultConnectionAuth0Uninitialized.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
