public import Auth0_Types_1
public import IETF_RFC_9110

extension Auth0 {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused(IETF.RFC.`9110`.Status, code: Swift.String?, reason: Swift.String?)
        case unreachable
        case unreadable
    }
}
