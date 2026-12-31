public import Auth0_Types_1
public import Auth0_Types_4
public import JSON

extension Auth0 {
    public enum FlowActionAirtable: Hashable, Sendable, JSON.Coded {
        indirect case flowActionAirtableCreateRecord(Auth0.FlowActionAirtableCreateRecord)
        indirect case flowActionAirtableListRecords(Auth0.FlowActionAirtableListRecords)
        indirect case flowActionAirtableUpdateRecord(Auth0.FlowActionAirtableUpdateRecord)
        case other(JSON)
    }
}

extension Auth0.FlowActionAirtable {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("AIRTABLE") && json["action"] == .string("CREATE_RECORD") {
                    return .flowActionAirtableCreateRecord(try Auth0.FlowActionAirtableCreateRecord.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("AIRTABLE") && json["action"] == .string("LIST_RECORDS") {
                    return .flowActionAirtableListRecords(try Auth0.FlowActionAirtableListRecords.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("AIRTABLE") && json["action"] == .string("UPDATE_RECORD") {
                    return .flowActionAirtableUpdateRecord(try Auth0.FlowActionAirtableUpdateRecord.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flowActionAirtableCreateRecord(let value): try Auth0.FlowActionAirtableCreateRecord.coder.json(value)
                case .flowActionAirtableListRecords(let value): try Auth0.FlowActionAirtableListRecords.coder.json(value)
                case .flowActionAirtableUpdateRecord(let value): try Auth0.FlowActionAirtableUpdateRecord.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
