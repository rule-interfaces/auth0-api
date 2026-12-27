public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateOrganizationClientRequestItem: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var useForMemberAccess: Bool

        public init(clientId: String, useForMemberAccess: Bool) {
            self.clientId = clientId
            self.useForMemberAccess = useForMemberAccess
        }
    }
}
