public import Auth0_Types_1
public import Auth0_Types_3
public import JSON

extension Auth0 {
    public enum CreateFlowsVaultConnectionAirtable: Hashable, Sendable, JSON.Coded {
        indirect case createFlowsVaultConnectionAirtableApiKey(Auth0.CreateFlowsVaultConnectionAirtableApiKey)
        indirect case createFlowsVaultConnectionAirtableUninitialized(Auth0.CreateFlowsVaultConnectionAirtableUninitialized)
        case other(JSON)
    }
}

extension Auth0.CreateFlowsVaultConnectionAirtable {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["app_id"] == .string("AIRTABLE") {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionAirtableApiKey(try Auth0.CreateFlowsVaultConnectionAirtableApiKey.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["app_id"] == .string("AIRTABLE") {
                    return .createFlowsVaultConnectionAirtableUninitialized(try Auth0.CreateFlowsVaultConnectionAirtableUninitialized.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createFlowsVaultConnectionAirtableApiKey(let value): try Auth0.CreateFlowsVaultConnectionAirtableApiKey.coder.json(value)
                case .createFlowsVaultConnectionAirtableUninitialized(let value): try Auth0.CreateFlowsVaultConnectionAirtableUninitialized.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
