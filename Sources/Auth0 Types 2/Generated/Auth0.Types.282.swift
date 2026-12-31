public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionHubspotUpsertContactParamsProperty: Hashable, Sendable, JSON.Coded {
        public var property: String
        public var value: JSON?

        public init(property: String, value: JSON? = nil) {
            self.property = property
            self.value = value
        }
    }
}
