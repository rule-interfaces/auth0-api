public import Auth0_Types_1
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListOrganizationInvitationsOffsetPaginatedResponseContent: Hashable, Sendable, JSON.Coded {
        public var start: Double?
        public var limit: Double?
        public var invitations: [Auth0.OrganizationInvitation]?

        public init(start: Double? = nil, limit: Double? = nil, invitations: [Auth0.OrganizationInvitation]? = nil) {
            self.start = start
            self.limit = limit
            self.invitations = invitations
        }
    }
}
