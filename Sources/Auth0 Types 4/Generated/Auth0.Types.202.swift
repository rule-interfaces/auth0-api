public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionHubspotUpsertContactParams: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var email: String
        public var properties: [Auth0.FlowActionHubspotUpsertContactParamsProperty]?
        @Rest
        public var additional: [String: JSON]

        public init(connectionId: String, email: String, properties: [Auth0.FlowActionHubspotUpsertContactParamsProperty]? = nil, additional: [String: JSON] = [:]) {
            self.connectionId = connectionId
            self.email = email
            self.properties = properties
            self.additional = additional
        }
    }
}
