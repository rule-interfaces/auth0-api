public import Auth0_Types_1
public import Auth0_Types_4
public import JSON

extension Auth0 {
    public enum FlowActionSalesforce: Hashable, Sendable, JSON.Coded {
        indirect case flowActionSalesforceCreateLead(Auth0.FlowActionSalesforceCreateLead)
        indirect case flowActionSalesforceGetLead(Auth0.FlowActionSalesforceGetLead)
        indirect case flowActionSalesforceSearchLeads(Auth0.FlowActionSalesforceSearchLeads)
        indirect case flowActionSalesforceUpdateLead(Auth0.FlowActionSalesforceUpdateLead)
        case other(JSON)
    }
}

extension Auth0.FlowActionSalesforce {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("SALESFORCE") && json["action"] == .string("CREATE_LEAD") {
                    return .flowActionSalesforceCreateLead(try Auth0.FlowActionSalesforceCreateLead.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("SALESFORCE") && json["action"] == .string("GET_LEAD") {
                    return .flowActionSalesforceGetLead(try Auth0.FlowActionSalesforceGetLead.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("SALESFORCE") && json["action"] == .string("SEARCH_LEADS") {
                    return .flowActionSalesforceSearchLeads(try Auth0.FlowActionSalesforceSearchLeads.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("SALESFORCE") && json["action"] == .string("UPDATE_LEAD") {
                    return .flowActionSalesforceUpdateLead(try Auth0.FlowActionSalesforceUpdateLead.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flowActionSalesforceCreateLead(let value): try Auth0.FlowActionSalesforceCreateLead.coder.json(value)
                case .flowActionSalesforceGetLead(let value): try Auth0.FlowActionSalesforceGetLead.coder.json(value)
                case .flowActionSalesforceSearchLeads(let value): try Auth0.FlowActionSalesforceSearchLeads.coder.json(value)
                case .flowActionSalesforceUpdateLead(let value): try Auth0.FlowActionSalesforceUpdateLead.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
