public import Auth0_Types_1
public import Auth0_Types_4
public import Auth0_Types_5
public import JSON

extension Auth0 {
    public enum FlowActionHubspot: Hashable, Sendable, JSON.Coded {
        indirect case flowActionHubspotEnrollContact(Auth0.FlowActionHubspotEnrollContact)
        indirect case flowActionHubspotGetContact(Auth0.FlowActionHubspotGetContact)
        indirect case flowActionHubspotUpsertContact(Auth0.FlowActionHubspotUpsertContact)
        case other(JSON)
    }
}

extension Auth0.FlowActionHubspot {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("HUBSPOT") && json["action"] == .string("ENROLL_CONTACT") {
                    return .flowActionHubspotEnrollContact(try Auth0.FlowActionHubspotEnrollContact.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("HUBSPOT") && json["action"] == .string("GET_CONTACT") {
                    return .flowActionHubspotGetContact(try Auth0.FlowActionHubspotGetContact.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("HUBSPOT") && json["action"] == .string("UPSERT_CONTACT") {
                    return .flowActionHubspotUpsertContact(try Auth0.FlowActionHubspotUpsertContact.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flowActionHubspotEnrollContact(let value): try Auth0.FlowActionHubspotEnrollContact.coder.json(value)
                case .flowActionHubspotGetContact(let value): try Auth0.FlowActionHubspotGetContact.coder.json(value)
                case .flowActionHubspotUpsertContact(let value): try Auth0.FlowActionHubspotUpsertContact.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
