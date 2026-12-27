public import Auth0_Types_1
public import Auth0_Types_3
public import JSON

extension Auth0 {
    public enum CreateFlowsVaultConnectionGoogleSheets: Hashable, Sendable, JSON.Coded {
        indirect case createFlowsVaultConnectionGoogleSheetsOauthCode(Auth0.CreateFlowsVaultConnectionGoogleSheetsOauthCode)
        indirect case createFlowsVaultConnectionGoogleSheetsUninitialized(Auth0.CreateFlowsVaultConnectionGoogleSheetsUninitialized)
        case other(JSON)
    }
}

extension Auth0.CreateFlowsVaultConnectionGoogleSheets {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["app_id"] == .string("GOOGLE_SHEETS") {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionGoogleSheetsOauthCode(try Auth0.CreateFlowsVaultConnectionGoogleSheetsOauthCode.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["app_id"] == .string("GOOGLE_SHEETS") {
                    return .createFlowsVaultConnectionGoogleSheetsUninitialized(try Auth0.CreateFlowsVaultConnectionGoogleSheetsUninitialized.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createFlowsVaultConnectionGoogleSheetsOauthCode(let value): try Auth0.CreateFlowsVaultConnectionGoogleSheetsOauthCode.coder.json(value)
                case .createFlowsVaultConnectionGoogleSheetsUninitialized(let value): try Auth0.CreateFlowsVaultConnectionGoogleSheetsUninitialized.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
