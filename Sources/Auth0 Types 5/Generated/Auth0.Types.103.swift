public import Auth0_Types_1
public import Auth0_Types_3
public import JSON

extension Auth0 {
    public enum CreateFlowsVaultConnectionSendgrid: Hashable, Sendable, JSON.Coded {
        indirect case createFlowsVaultConnectionSendgridApiKey(Auth0.CreateFlowsVaultConnectionSendgridApiKey)
        indirect case createFlowsVaultConnectionSendgridUninitialized(Auth0.CreateFlowsVaultConnectionSendgridUninitialized)
        case other(JSON)
    }
}

extension Auth0.CreateFlowsVaultConnectionSendgrid {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["app_id"] == .string("SENDGRID") {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionSendgridApiKey(try Auth0.CreateFlowsVaultConnectionSendgridApiKey.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["app_id"] == .string("SENDGRID") {
                    return .createFlowsVaultConnectionSendgridUninitialized(try Auth0.CreateFlowsVaultConnectionSendgridUninitialized.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createFlowsVaultConnectionSendgridApiKey(let value): try Auth0.CreateFlowsVaultConnectionSendgridApiKey.coder.json(value)
                case .createFlowsVaultConnectionSendgridUninitialized(let value): try Auth0.CreateFlowsVaultConnectionSendgridUninitialized.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
