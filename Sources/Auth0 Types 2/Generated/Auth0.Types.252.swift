public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionMailchimpUpsertMemberParamsMember: Hashable, Sendable, JSON.Coded {
        public var emailAddress: String
        public var statusIfNew: String
        public var mergeFields: JSON?

        public init(emailAddress: String, statusIfNew: String, mergeFields: JSON? = nil) {
            self.emailAddress = emailAddress
            self.statusIfNew = statusIfNew
            self.mergeFields = mergeFields
        }
    }
}
