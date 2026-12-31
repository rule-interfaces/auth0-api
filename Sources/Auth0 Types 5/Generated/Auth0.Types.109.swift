public import Auth0_Types_1
public import Auth0_Types_4
public import JSON

extension Auth0 {
    public enum FlowActionActivecampaign: Hashable, Sendable, JSON.Coded {
        indirect case flowActionActivecampaignListContacts(Auth0.FlowActionActivecampaignListContacts)
        indirect case flowActionActivecampaignUpsertContact(Auth0.FlowActionActivecampaignUpsertContact)
        case other(JSON)
    }
}

extension Auth0.FlowActionActivecampaign {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("ACTIVECAMPAIGN") && json["action"] == .string("LIST_CONTACTS") {
                    return .flowActionActivecampaignListContacts(try Auth0.FlowActionActivecampaignListContacts.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("ACTIVECAMPAIGN") && json["action"] == .string("UPSERT_CONTACT") {
                    return .flowActionActivecampaignUpsertContact(try Auth0.FlowActionActivecampaignUpsertContact.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flowActionActivecampaignListContacts(let value): try Auth0.FlowActionActivecampaignListContacts.coder.json(value)
                case .flowActionActivecampaignUpsertContact(let value): try Auth0.FlowActionActivecampaignUpsertContact.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
