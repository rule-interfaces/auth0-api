public import Auth0_Types_1
public import Auth0_Types_4
public import Auth0_Types_5
public import JSON

extension Auth0 {
    public enum FlowActionStripe: Hashable, Sendable, JSON.Coded {
        indirect case flowActionStripeAddTaxId(Auth0.FlowActionStripeAddTaxId)
        indirect case flowActionStripeCreateCustomer(Auth0.FlowActionStripeCreateCustomer)
        indirect case flowActionStripeCreatePortalSession(Auth0.FlowActionStripeCreatePortalSession)
        indirect case flowActionStripeDeleteTaxId(Auth0.FlowActionStripeDeleteTaxId)
        indirect case flowActionStripeFindCustomers(Auth0.FlowActionStripeFindCustomers)
        indirect case flowActionStripeGetCustomer(Auth0.FlowActionStripeGetCustomer)
        indirect case flowActionStripeUpdateCustomer(Auth0.FlowActionStripeUpdateCustomer)
        case other(JSON)
    }
}

extension Auth0.FlowActionStripe {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("STRIPE") && json["action"] == .string("ADD_TAX_ID") {
                    return .flowActionStripeAddTaxId(try Auth0.FlowActionStripeAddTaxId.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("STRIPE") && json["action"] == .string("CREATE_CUSTOMER") {
                    return .flowActionStripeCreateCustomer(try Auth0.FlowActionStripeCreateCustomer.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("STRIPE") && json["action"] == .string("CREATE_PORTAL_SESSION") {
                    return .flowActionStripeCreatePortalSession(try Auth0.FlowActionStripeCreatePortalSession.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("STRIPE") && json["action"] == .string("DELETE_TAX_ID") {
                    return .flowActionStripeDeleteTaxId(try Auth0.FlowActionStripeDeleteTaxId.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("STRIPE") && json["action"] == .string("FIND_CUSTOMERS") {
                    return .flowActionStripeFindCustomers(try Auth0.FlowActionStripeFindCustomers.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("STRIPE") && json["action"] == .string("GET_CUSTOMER") {
                    return .flowActionStripeGetCustomer(try Auth0.FlowActionStripeGetCustomer.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("STRIPE") && json["action"] == .string("UPDATE_CUSTOMER") {
                    return .flowActionStripeUpdateCustomer(try Auth0.FlowActionStripeUpdateCustomer.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flowActionStripeAddTaxId(let value): try Auth0.FlowActionStripeAddTaxId.coder.json(value)
                case .flowActionStripeCreateCustomer(let value): try Auth0.FlowActionStripeCreateCustomer.coder.json(value)
                case .flowActionStripeCreatePortalSession(let value): try Auth0.FlowActionStripeCreatePortalSession.coder.json(value)
                case .flowActionStripeDeleteTaxId(let value): try Auth0.FlowActionStripeDeleteTaxId.coder.json(value)
                case .flowActionStripeFindCustomers(let value): try Auth0.FlowActionStripeFindCustomers.coder.json(value)
                case .flowActionStripeGetCustomer(let value): try Auth0.FlowActionStripeGetCustomer.coder.json(value)
                case .flowActionStripeUpdateCustomer(let value): try Auth0.FlowActionStripeUpdateCustomer.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
