public import Auth0_Types_1
public import Auth0_Types_3
public import JSON

extension Auth0 {
    public enum CreateFlowsVaultConnectionStripe: Hashable, Sendable, JSON.Coded {
        indirect case createFlowsVaultConnectionStripeKeyPair(Auth0.CreateFlowsVaultConnectionStripeKeyPair)
        indirect case createFlowsVaultConnectionStripeOauthCode(Auth0.CreateFlowsVaultConnectionStripeOauthCode)
        indirect case createFlowsVaultConnectionStripeUninitialized(Auth0.CreateFlowsVaultConnectionStripeUninitialized)
        case other(JSON)
    }
}

extension Auth0.CreateFlowsVaultConnectionStripe {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["app_id"] == .string("STRIPE") {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionStripeKeyPair(try Auth0.CreateFlowsVaultConnectionStripeKeyPair.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["app_id"] == .string("STRIPE") {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionStripeOauthCode(try Auth0.CreateFlowsVaultConnectionStripeOauthCode.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["app_id"] == .string("STRIPE") {
                    return .createFlowsVaultConnectionStripeUninitialized(try Auth0.CreateFlowsVaultConnectionStripeUninitialized.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createFlowsVaultConnectionStripeKeyPair(let value): try Auth0.CreateFlowsVaultConnectionStripeKeyPair.coder.json(value)
                case .createFlowsVaultConnectionStripeOauthCode(let value): try Auth0.CreateFlowsVaultConnectionStripeOauthCode.coder.json(value)
                case .createFlowsVaultConnectionStripeUninitialized(let value): try Auth0.CreateFlowsVaultConnectionStripeUninitialized.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
