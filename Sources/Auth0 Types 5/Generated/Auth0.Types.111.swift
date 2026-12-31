public import Auth0_Types_1
public import Auth0_Types_4
public import JSON

extension Auth0 {
    public enum FlowActionClearbit: Hashable, Sendable, JSON.Coded {
        indirect case flowActionClearbitFindPerson(Auth0.FlowActionClearbitFindPerson)
        indirect case flowActionClearbitFindCompany(Auth0.FlowActionClearbitFindCompany)
        case other(JSON)
    }
}

extension Auth0.FlowActionClearbit {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("CLEARBIT") && json["action"] == .string("FIND_PERSON") {
                    return .flowActionClearbitFindPerson(try Auth0.FlowActionClearbitFindPerson.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("CLEARBIT") && json["action"] == .string("FIND_COMPANY") {
                    return .flowActionClearbitFindCompany(try Auth0.FlowActionClearbitFindCompany.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flowActionClearbitFindPerson(let value): try Auth0.FlowActionClearbitFindPerson.coder.json(value)
                case .flowActionClearbitFindCompany(let value): try Auth0.FlowActionClearbitFindCompany.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
