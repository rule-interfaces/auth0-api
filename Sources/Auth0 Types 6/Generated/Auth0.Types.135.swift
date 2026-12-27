public import Auth0_Types_1
public import Auth0_Types_5
public import JSON

extension Auth0 {
    public enum FlowActionPipedrive: Hashable, Sendable, JSON.Coded {
        indirect case flowActionPipedriveAddDeal(Auth0.FlowActionPipedriveAddDeal)
        indirect case flowActionPipedriveAddOrganization(Auth0.FlowActionPipedriveAddOrganization)
        indirect case flowActionPipedriveAddPerson(Auth0.FlowActionPipedriveAddPerson)
        case other(JSON)
    }
}

extension Auth0.FlowActionPipedrive {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("PIPEDRIVE") && json["action"] == .string("ADD_DEAL") {
                    return .flowActionPipedriveAddDeal(try Auth0.FlowActionPipedriveAddDeal.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("PIPEDRIVE") && json["action"] == .string("ADD_ORGANIZATION") {
                    return .flowActionPipedriveAddOrganization(try Auth0.FlowActionPipedriveAddOrganization.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("PIPEDRIVE") && json["action"] == .string("ADD_PERSON") {
                    return .flowActionPipedriveAddPerson(try Auth0.FlowActionPipedriveAddPerson.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flowActionPipedriveAddDeal(let value): try Auth0.FlowActionPipedriveAddDeal.coder.json(value)
                case .flowActionPipedriveAddOrganization(let value): try Auth0.FlowActionPipedriveAddOrganization.coder.json(value)
                case .flowActionPipedriveAddPerson(let value): try Auth0.FlowActionPipedriveAddPerson.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
