public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationClientAssociation: Hashable, Sendable, JSON.Coded {
        public var useForMemberAccess: Bool?

        public init(useForMemberAccess: Bool? = nil) {
            self.useForMemberAccess = useForMemberAccess
        }
    }
}
