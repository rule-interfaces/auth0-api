public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionMailchimpUpsertMemberParams: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var listId: String
        public var member: Auth0.FlowActionMailchimpUpsertMemberParamsMember

        public init(connectionId: String, listId: String, member: Auth0.FlowActionMailchimpUpsertMemberParamsMember) {
            self.connectionId = connectionId
            self.listId = listId
            self.member = member
        }
    }
}
