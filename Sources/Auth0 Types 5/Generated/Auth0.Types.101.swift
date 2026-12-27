public import Auth0_Types_1
public import Auth0_Types_3
public import JSON

extension Auth0 {
    public enum CreateFlowsVaultConnectionPipedrive: Hashable, Sendable, JSON.Coded {
        indirect case createFlowsVaultConnectionPipedriveToken(Auth0.CreateFlowsVaultConnectionPipedriveToken)
        indirect case createFlowsVaultConnectionPipedriveOauthCode(Auth0.CreateFlowsVaultConnectionPipedriveOauthCode)
        indirect case createFlowsVaultConnectionPipedriveUninitialized(Auth0.CreateFlowsVaultConnectionPipedriveUninitialized)
        case other(JSON)
    }
}

extension Auth0.CreateFlowsVaultConnectionPipedrive {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["app_id"] == .string("PIPEDRIVE") {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionPipedriveToken(try Auth0.CreateFlowsVaultConnectionPipedriveToken.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["app_id"] == .string("PIPEDRIVE") {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionPipedriveOauthCode(try Auth0.CreateFlowsVaultConnectionPipedriveOauthCode.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["app_id"] == .string("PIPEDRIVE") {
                    return .createFlowsVaultConnectionPipedriveUninitialized(try Auth0.CreateFlowsVaultConnectionPipedriveUninitialized.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createFlowsVaultConnectionPipedriveToken(let value): try Auth0.CreateFlowsVaultConnectionPipedriveToken.coder.json(value)
                case .createFlowsVaultConnectionPipedriveOauthCode(let value): try Auth0.CreateFlowsVaultConnectionPipedriveOauthCode.coder.json(value)
                case .createFlowsVaultConnectionPipedriveUninitialized(let value): try Auth0.CreateFlowsVaultConnectionPipedriveUninitialized.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
