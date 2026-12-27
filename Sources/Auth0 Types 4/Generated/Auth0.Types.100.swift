public import Auth0_Types_1
public import Auth0_Types_3
public import JSON

extension Auth0 {
    public enum CreateFlowsVaultConnectionBigquery: Hashable, Sendable, JSON.Coded {
        indirect case createFlowsVaultConnectionBigqueryJwt(Auth0.CreateFlowsVaultConnectionBigqueryJwt)
        indirect case createFlowsVaultConnectionBigqueryUninitialized(Auth0.CreateFlowsVaultConnectionBigqueryUninitialized)
        case other(JSON)
    }
}

extension Auth0.CreateFlowsVaultConnectionBigquery {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["app_id"] == .string("BIGQUERY") {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionBigqueryJwt(try Auth0.CreateFlowsVaultConnectionBigqueryJwt.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["app_id"] == .string("BIGQUERY") {
                    return .createFlowsVaultConnectionBigqueryUninitialized(try Auth0.CreateFlowsVaultConnectionBigqueryUninitialized.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createFlowsVaultConnectionBigqueryJwt(let value): try Auth0.CreateFlowsVaultConnectionBigqueryJwt.coder.json(value)
                case .createFlowsVaultConnectionBigqueryUninitialized(let value): try Auth0.CreateFlowsVaultConnectionBigqueryUninitialized.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
