public import Auth0_Types_1
public import Auth0_Types_3
public import JSON

extension Auth0 {
    public enum CreateFlowsVaultConnectionSlack: Hashable, Sendable, JSON.Coded {
        indirect case createFlowsVaultConnectionSlackWebhook(Auth0.CreateFlowsVaultConnectionSlackWebhook)
        indirect case createFlowsVaultConnectionSlackOauthCode(Auth0.CreateFlowsVaultConnectionSlackOauthCode)
        indirect case createFlowsVaultConnectionSlackUninitialized(Auth0.CreateFlowsVaultConnectionSlackUninitialized)
        case other(JSON)
    }
}

extension Auth0.CreateFlowsVaultConnectionSlack {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["app_id"] == .string("SLACK") {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionSlackWebhook(try Auth0.CreateFlowsVaultConnectionSlackWebhook.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["app_id"] == .string("SLACK") {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionSlackOauthCode(try Auth0.CreateFlowsVaultConnectionSlackOauthCode.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["app_id"] == .string("SLACK") {
                    return .createFlowsVaultConnectionSlackUninitialized(try Auth0.CreateFlowsVaultConnectionSlackUninitialized.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createFlowsVaultConnectionSlackWebhook(let value): try Auth0.CreateFlowsVaultConnectionSlackWebhook.coder.json(value)
                case .createFlowsVaultConnectionSlackOauthCode(let value): try Auth0.CreateFlowsVaultConnectionSlackOauthCode.coder.json(value)
                case .createFlowsVaultConnectionSlackUninitialized(let value): try Auth0.CreateFlowsVaultConnectionSlackUninitialized.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
