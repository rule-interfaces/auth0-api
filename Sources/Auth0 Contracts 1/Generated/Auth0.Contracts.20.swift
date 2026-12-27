public import Auth0_Types
public import Auth0_Types_2
public import Auth0_Types_4
public import Auth0_Types_5
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts1.AttackProtection {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SuspiciousIpThrottling: SuspiciousIpThrottling.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Auth0.Failure) -> Auth0.GetSuspiciousIPThrottlingSettingsResponseContent
            func update(_ request: Auth0Contracts1.AttackProtection.SuspiciousIpThrottling.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateSuspiciousIPThrottlingSettingsResponseContent
        }
    }
}

extension Auth0Contracts1.AttackProtection.SuspiciousIpThrottling: HTTP.Interface {}

extension Auth0Contracts1.AttackProtection.SuspiciousIpThrottling.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/attack-protection/suspicious-ip-throttling"
    }
}

extension Auth0Contracts1.AttackProtection.SuspiciousIpThrottling.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/attack-protection/suspicious-ip-throttling"
        HTTP.Body.json(Auth0Contracts1.AttackProtection.SuspiciousIpThrottling.Request.Update.self)
    }
}

extension Auth0Contracts1.AttackProtection.SuspiciousIpThrottling {
    public enum Request {}
}

extension Auth0Contracts1.AttackProtection.SuspiciousIpThrottling.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var shields: [Auth0Contracts1.AttackProtection.SuspiciousIpThrottling.Request.Update.Shields]?
        public var allowlist: [Auth0.SuspiciousIPThrottlingAllowlistItem]?
        public var stage: Auth0.SuspiciousIPThrottlingStage?

        public init(
            enabled: Bool? = nil,
            shields: [Auth0Contracts1.AttackProtection.SuspiciousIpThrottling.Request.Update.Shields]? = nil,
            allowlist: [Auth0.SuspiciousIPThrottlingAllowlistItem]? = nil,
            stage: Auth0.SuspiciousIPThrottlingStage? = nil
        ) {
            self.enabled = enabled
            self.shields = shields
            self.allowlist = allowlist
            self.stage = stage
        }
    }
}

extension Auth0Contracts1.AttackProtection.SuspiciousIpThrottling.Request.Update.Shields {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "block": .block
            case "admin_notification": .adminNotification
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .block: "block"
        case .adminNotification: "admin_notification"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts1.AttackProtection.SuspiciousIpThrottling.Request.Update {
    public enum Shields: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case adminNotification
        case other(String)
    }
}
