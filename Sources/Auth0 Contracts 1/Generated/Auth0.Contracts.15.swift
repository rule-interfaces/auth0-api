public import Auth0_Types
public import Auth0_Types_3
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
    public struct BreachedPasswordDetection: BreachedPasswordDetection.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Auth0.Failure) -> Auth0.GetBreachedPasswordDetectionSettingsResponseContent
            func update(
                _ request: Auth0Contracts1.AttackProtection.BreachedPasswordDetection.Request.Update
            ) async throws(Auth0.Failure) -> Auth0.UpdateBreachedPasswordDetectionSettingsResponseContent
        }
    }
}

extension Auth0Contracts1.AttackProtection.BreachedPasswordDetection: HTTP.Interface {}

extension Auth0Contracts1.AttackProtection.BreachedPasswordDetection.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/attack-protection/breached-password-detection"
    }
}

extension Auth0Contracts1.AttackProtection.BreachedPasswordDetection.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/attack-protection/breached-password-detection"
        HTTP.Body.json(Auth0Contracts1.AttackProtection.BreachedPasswordDetection.Request.Update.self)
    }
}

extension Auth0Contracts1.AttackProtection.BreachedPasswordDetection {
    public enum Request {}
}

extension Auth0Contracts1.AttackProtection.BreachedPasswordDetection.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var shields: [Auth0Contracts1.AttackProtection.BreachedPasswordDetection.Request.Update.Shields]?
        public var adminNotificationFrequency: [Auth0Contracts1.AttackProtection.BreachedPasswordDetection.Request.Update.AdminNotificationFrequency]?
        public var method: Auth0Contracts1.AttackProtection.BreachedPasswordDetection.Request.Update.Method?
        public var stage: Auth0.BreachedPasswordDetectionStage?

        public init(
            enabled: Bool? = nil,
            shields: [Auth0Contracts1.AttackProtection.BreachedPasswordDetection.Request.Update.Shields]? = nil,
            adminNotificationFrequency: [Auth0Contracts1.AttackProtection.BreachedPasswordDetection.Request.Update.AdminNotificationFrequency]? = nil,
            method: Auth0Contracts1.AttackProtection.BreachedPasswordDetection.Request.Update.Method? = nil,
            stage: Auth0.BreachedPasswordDetectionStage? = nil
        ) {
            self.enabled = enabled
            self.shields = shields
            self.adminNotificationFrequency = adminNotificationFrequency
            self.method = method
            self.stage = stage
        }
    }
}

extension Auth0Contracts1.AttackProtection.BreachedPasswordDetection.Request.Update.Shields {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "block": .block
            case "user_notification": .userNotification
            case "admin_notification": .adminNotification
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .block: "block"
        case .userNotification: "user_notification"
        case .adminNotification: "admin_notification"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts1.AttackProtection.BreachedPasswordDetection.Request.Update.AdminNotificationFrequency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "immediately": .immediately
            case "daily": .daily
            case "weekly": .weekly
            case "monthly": .monthly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .immediately: "immediately"
        case .daily: "daily"
        case .weekly: "weekly"
        case .monthly: "monthly"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts1.AttackProtection.BreachedPasswordDetection.Request.Update.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "enhanced": .enhanced
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .enhanced: "enhanced"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts1.AttackProtection.BreachedPasswordDetection.Request.Update {
    public enum Shields: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case userNotification
        case adminNotification
        case other(String)
    }
}

extension Auth0Contracts1.AttackProtection.BreachedPasswordDetection.Request.Update {
    public enum AdminNotificationFrequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case immediately
        case daily
        case weekly
        case monthly
        case other(String)
    }
}

extension Auth0Contracts1.AttackProtection.BreachedPasswordDetection.Request.Update {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case enhanced
        case other(String)
    }
}
