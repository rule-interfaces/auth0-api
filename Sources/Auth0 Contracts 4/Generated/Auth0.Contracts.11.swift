public import Auth0_Types
public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension Auth0Contracts4.SelfServiceProfiles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SsoTicket: SsoTicket.Interface, Sendable {
        public protocol Interface {
            func revoke(profileId: String, id: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts4.SelfServiceProfiles.SsoTicket: HTTP.Interface {}

extension Auth0Contracts4.SelfServiceProfiles.SsoTicket.Revoke: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/self-service-profiles"
        \.profileId
        "sso-ticket"
        \.id
        "revoke"
    }
}
