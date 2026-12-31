public import Auth0_Types_1
public import Auth0_Types_3
public import JSON

extension Auth0 {
    public enum CreateFlowsVaultConnectionHttp: Hashable, Sendable, JSON.Coded {
        indirect case createFlowsVaultConnectionHttpBearer(Auth0.CreateFlowsVaultConnectionHttpBearer)
        indirect case createFlowsVaultConnectionHttpBasicAuth(Auth0.CreateFlowsVaultConnectionHttpBasicAuth)
        indirect case createFlowsVaultConnectionHttpApiKey(Auth0.CreateFlowsVaultConnectionHttpApiKey)
        indirect case createFlowsVaultConnectionHttpOauthClientCredentials(Auth0.CreateFlowsVaultConnectionHttpOauthClientCredentials)
        indirect case createFlowsVaultConnectionHttpUninitialized(Auth0.CreateFlowsVaultConnectionHttpUninitialized)
        case other(JSON)
    }
}

extension Auth0.CreateFlowsVaultConnectionHttp {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["app_id"] == .string("HTTP") {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionHttpBearer(try Auth0.CreateFlowsVaultConnectionHttpBearer.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["app_id"] == .string("HTTP") {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionHttpBasicAuth(try Auth0.CreateFlowsVaultConnectionHttpBasicAuth.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["app_id"] == .string("HTTP") {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionHttpApiKey(try Auth0.CreateFlowsVaultConnectionHttpApiKey.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["app_id"] == .string("HTTP") {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionHttpOauthClientCredentials(try Auth0.CreateFlowsVaultConnectionHttpOauthClientCredentials.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["app_id"] == .string("HTTP") {
                    return .createFlowsVaultConnectionHttpUninitialized(try Auth0.CreateFlowsVaultConnectionHttpUninitialized.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createFlowsVaultConnectionHttpBearer(let value): try Auth0.CreateFlowsVaultConnectionHttpBearer.coder.json(value)
                case .createFlowsVaultConnectionHttpBasicAuth(let value): try Auth0.CreateFlowsVaultConnectionHttpBasicAuth.coder.json(value)
                case .createFlowsVaultConnectionHttpApiKey(let value): try Auth0.CreateFlowsVaultConnectionHttpApiKey.coder.json(value)
                case .createFlowsVaultConnectionHttpOauthClientCredentials(let value): try Auth0.CreateFlowsVaultConnectionHttpOauthClientCredentials.coder.json(value)
                case .createFlowsVaultConnectionHttpUninitialized(let value): try Auth0.CreateFlowsVaultConnectionHttpUninitialized.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
