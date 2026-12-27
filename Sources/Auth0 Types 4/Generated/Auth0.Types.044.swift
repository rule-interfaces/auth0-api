public import Auth0_Types_1
public import Auth0_Types_2
public import JSON

extension Auth0 {
    public enum UpdateFlowsVaultConnectionSetup: Hashable, Sendable, JSON.Coded {
        indirect case flowsVaultConnectioSetupApiKeyWithBaseUrl(Auth0.FlowsVaultConnectioSetupApiKeyWithBaseUrl)
        indirect case flowsVaultConnectioSetupApiKey(Auth0.FlowsVaultConnectioSetupApiKey)
        indirect case flowsVaultConnectioSetupOauthApp(Auth0.FlowsVaultConnectioSetupOauthApp)
        indirect case flowsVaultConnectioSetupBigqueryOauthJwt(Auth0.FlowsVaultConnectioSetupBigqueryOauthJwt)
        indirect case flowsVaultConnectioSetupSecretApiKey(Auth0.FlowsVaultConnectioSetupSecretApiKey)
        indirect case flowsVaultConnectioSetupOauthCode(Auth0.FlowsVaultConnectioSetupOauthCode)
        indirect case flowsVaultConnectioSetupHttpBearer(Auth0.FlowsVaultConnectioSetupHttpBearer)
        indirect case flowsVaultConnectionHttpBasicAuthSetup(Auth0.FlowsVaultConnectionHttpBasicAuthSetup)
        indirect case flowsVaultConnectionHttpApiKeySetup(Auth0.FlowsVaultConnectionHttpApiKeySetup)
        indirect case flowsVaultConnectionHttpOauthClientCredentialsSetup(Auth0.FlowsVaultConnectionHttpOauthClientCredentialsSetup)
        indirect case flowsVaultConnectioSetupJwt(Auth0.FlowsVaultConnectioSetupJwt)
        indirect case flowsVaultConnectioSetupMailjetApiKey(Auth0.FlowsVaultConnectioSetupMailjetApiKey)
        indirect case flowsVaultConnectioSetupToken(Auth0.FlowsVaultConnectioSetupToken)
        indirect case flowsVaultConnectioSetupWebhook(Auth0.FlowsVaultConnectioSetupWebhook)
        indirect case flowsVaultConnectioSetupStripeKeyPair(Auth0.FlowsVaultConnectioSetupStripeKeyPair)
        indirect case flowsVaultConnectioSetupTwilioApiKey(Auth0.FlowsVaultConnectioSetupTwilioApiKey)
        case other(JSON)
    }
}

extension Auth0.UpdateFlowsVaultConnectionSetup {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("OAUTH_APP") { return .flowsVaultConnectioSetupOauthApp(try Auth0.FlowsVaultConnectioSetupOauthApp.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("API_KEY") {
                    do throws(JSON.Error) {
                        return .flowsVaultConnectionHttpApiKeySetup(try Auth0.FlowsVaultConnectionHttpApiKeySetup.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("OAUTH_CLIENT_CREDENTIALS") {
                    return .flowsVaultConnectionHttpOauthClientCredentialsSetup(try Auth0.FlowsVaultConnectionHttpOauthClientCredentialsSetup.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("API_KEY") {
                    do throws(JSON.Error) {
                        return .flowsVaultConnectioSetupApiKeyWithBaseUrl(try Auth0.FlowsVaultConnectioSetupApiKeyWithBaseUrl.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("API_KEY") {
                    do throws(JSON.Error) {
                        return .flowsVaultConnectioSetupMailjetApiKey(try Auth0.FlowsVaultConnectioSetupMailjetApiKey.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("KEY_PAIR") { return .flowsVaultConnectioSetupStripeKeyPair(try Auth0.FlowsVaultConnectioSetupStripeKeyPair.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("API_KEY") {
                    do throws(JSON.Error) {
                        return .flowsVaultConnectioSetupTwilioApiKey(try Auth0.FlowsVaultConnectioSetupTwilioApiKey.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("API_KEY") {
                    do throws(JSON.Error) {
                        return .flowsVaultConnectioSetupApiKey(try Auth0.FlowsVaultConnectioSetupApiKey.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("API_KEY") { return .flowsVaultConnectioSetupSecretApiKey(try Auth0.FlowsVaultConnectioSetupSecretApiKey.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("BEARER") { return .flowsVaultConnectioSetupHttpBearer(try Auth0.FlowsVaultConnectioSetupHttpBearer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("BASIC_AUTH") { return .flowsVaultConnectionHttpBasicAuthSetup(try Auth0.FlowsVaultConnectionHttpBasicAuthSetup.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("JWT") { return .flowsVaultConnectioSetupJwt(try Auth0.FlowsVaultConnectioSetupJwt.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("TOKEN") { return .flowsVaultConnectioSetupToken(try Auth0.FlowsVaultConnectioSetupToken.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("WEBHOOK") { return .flowsVaultConnectioSetupWebhook(try Auth0.FlowsVaultConnectioSetupWebhook.coder.parse(json: json)) }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .flowsVaultConnectioSetupBigqueryOauthJwt(try Auth0.FlowsVaultConnectioSetupBigqueryOauthJwt.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .flowsVaultConnectioSetupOauthCode(try Auth0.FlowsVaultConnectioSetupOauthCode.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flowsVaultConnectioSetupApiKeyWithBaseUrl(let value): try Auth0.FlowsVaultConnectioSetupApiKeyWithBaseUrl.coder.json(value)
                case .flowsVaultConnectioSetupApiKey(let value): try Auth0.FlowsVaultConnectioSetupApiKey.coder.json(value)
                case .flowsVaultConnectioSetupOauthApp(let value): try Auth0.FlowsVaultConnectioSetupOauthApp.coder.json(value)
                case .flowsVaultConnectioSetupBigqueryOauthJwt(let value): try Auth0.FlowsVaultConnectioSetupBigqueryOauthJwt.coder.json(value)
                case .flowsVaultConnectioSetupSecretApiKey(let value): try Auth0.FlowsVaultConnectioSetupSecretApiKey.coder.json(value)
                case .flowsVaultConnectioSetupOauthCode(let value): try Auth0.FlowsVaultConnectioSetupOauthCode.coder.json(value)
                case .flowsVaultConnectioSetupHttpBearer(let value): try Auth0.FlowsVaultConnectioSetupHttpBearer.coder.json(value)
                case .flowsVaultConnectionHttpBasicAuthSetup(let value): try Auth0.FlowsVaultConnectionHttpBasicAuthSetup.coder.json(value)
                case .flowsVaultConnectionHttpApiKeySetup(let value): try Auth0.FlowsVaultConnectionHttpApiKeySetup.coder.json(value)
                case .flowsVaultConnectionHttpOauthClientCredentialsSetup(let value): try Auth0.FlowsVaultConnectionHttpOauthClientCredentialsSetup.coder.json(value)
                case .flowsVaultConnectioSetupJwt(let value): try Auth0.FlowsVaultConnectioSetupJwt.coder.json(value)
                case .flowsVaultConnectioSetupMailjetApiKey(let value): try Auth0.FlowsVaultConnectioSetupMailjetApiKey.coder.json(value)
                case .flowsVaultConnectioSetupToken(let value): try Auth0.FlowsVaultConnectioSetupToken.coder.json(value)
                case .flowsVaultConnectioSetupWebhook(let value): try Auth0.FlowsVaultConnectioSetupWebhook.coder.json(value)
                case .flowsVaultConnectioSetupStripeKeyPair(let value): try Auth0.FlowsVaultConnectioSetupStripeKeyPair.coder.json(value)
                case .flowsVaultConnectioSetupTwilioApiKey(let value): try Auth0.FlowsVaultConnectioSetupTwilioApiKey.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
