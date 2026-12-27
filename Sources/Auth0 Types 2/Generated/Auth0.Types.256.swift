public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionSalesforceSearchLeadsParams: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var searchField: Auth0.FlowActionSalesforceSearchLeadsParams.SearchField
        public var searchValue: String
        public var leadFields: [String]

        public init(connectionId: String, searchField: Auth0.FlowActionSalesforceSearchLeadsParams.SearchField, searchValue: String, leadFields: [String]) {
            self.connectionId = connectionId
            self.searchField = searchField
            self.searchValue = searchValue
            self.leadFields = leadFields
        }
    }
}

extension Auth0.FlowActionSalesforceSearchLeadsParams.SearchField {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "email": .email
            case "name": .name
            case "phone": .phone
            case "all": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .email: "email"
        case .name: "name"
        case .phone: "phone"
        case .all: "all"
        case .other(let value): value
        }
    }
}

extension Auth0.FlowActionSalesforceSearchLeadsParams {
    public enum SearchField: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case name
        case phone
        case all
        case other(String)
    }
}
