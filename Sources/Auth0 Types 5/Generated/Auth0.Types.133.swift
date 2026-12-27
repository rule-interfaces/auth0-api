public import Auth0_Types_1
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListOrganizationMembersPaginatedResponseContent: Hashable, Sendable, JSON.Coded {
        public var next: String?
        public var members: [Auth0.OrganizationMember]?
        @Rest
        public var additional: [String: JSON]

        public init(next: String? = nil, members: [Auth0.OrganizationMember]? = nil, additional: [String: JSON] = [:]) {
            self.next = next
            self.members = members
            self.additional = additional
        }
    }
}
