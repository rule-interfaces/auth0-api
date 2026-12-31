public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionPipedriveAddOrganizationParams: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var name: String
        public var ownerId: Auth0.FlowActionPipedriveAddOrganizationParamsOwnerId?
        public var fields: JSON?

        public init(connectionId: String, name: String, ownerId: Auth0.FlowActionPipedriveAddOrganizationParamsOwnerId? = nil, fields: JSON? = nil) {
            self.connectionId = connectionId
            self.name = name
            self.ownerId = ownerId
            self.fields = fields
        }
    }
}
