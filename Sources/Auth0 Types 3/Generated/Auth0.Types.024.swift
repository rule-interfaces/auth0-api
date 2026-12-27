public import Auth0_Types_1
public import Auth0_Types_2
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateOrganizationInvitationResponseContent: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var organizationId: String?
        public var inviter: Auth0.OrganizationInvitationInviter?
        public var invitee: Auth0.OrganizationInvitationInvitee?
        public var invitationUrl: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var clientId: String?
        public var connectionId: String?
        public var appMetadata: JSON?
        public var userMetadata: JSON?
        public var roles: [String]?
        public var ticketId: String?

        public init(
            id: String? = nil,
            organizationId: String? = nil,
            inviter: Auth0.OrganizationInvitationInviter? = nil,
            invitee: Auth0.OrganizationInvitationInvitee? = nil,
            invitationUrl: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            clientId: String? = nil,
            connectionId: String? = nil,
            appMetadata: JSON? = nil,
            userMetadata: JSON? = nil,
            roles: [String]? = nil,
            ticketId: String? = nil
        ) {
            self.id = id
            self.organizationId = organizationId
            self.inviter = inviter
            self.invitee = invitee
            self.invitationUrl = invitationUrl
            self.createdAt = createdAt
            self.expiresAt = expiresAt
            self.clientId = clientId
            self.connectionId = connectionId
            self.appMetadata = appMetadata
            self.userMetadata = userMetadata
            self.roles = roles
            self.ticketId = ticketId
        }
    }
}
