public import Auth0_Types_1
public import Auth0_Types_3
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateBreachedPasswordDetectionSettingsResponseContent: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var shields: [Auth0.UpdateBreachedPasswordDetectionSettingsResponseContent.Shields]?
        public var adminNotificationFrequency: [Auth0.UpdateBreachedPasswordDetectionSettingsResponseContent.AdminNotificationFrequency]?
        public var method: Auth0.UpdateBreachedPasswordDetectionSettingsResponseContent.Method?
        public var stage: Auth0.BreachedPasswordDetectionStage?

        public init(
            enabled: Bool? = nil,
            shields: [Auth0.UpdateBreachedPasswordDetectionSettingsResponseContent.Shields]? = nil,
            adminNotificationFrequency: [Auth0.UpdateBreachedPasswordDetectionSettingsResponseContent.AdminNotificationFrequency]? = nil,
            method: Auth0.UpdateBreachedPasswordDetectionSettingsResponseContent.Method? = nil,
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

extension Auth0.UpdateBreachedPasswordDetectionSettingsResponseContent.Shields {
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

extension Auth0.UpdateBreachedPasswordDetectionSettingsResponseContent.AdminNotificationFrequency {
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

extension Auth0.UpdateBreachedPasswordDetectionSettingsResponseContent.Method {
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

extension Auth0.UpdateBreachedPasswordDetectionSettingsResponseContent {
    public enum Shields: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case userNotification
        case adminNotification
        case other(String)
    }
}

extension Auth0.UpdateBreachedPasswordDetectionSettingsResponseContent {
    public enum AdminNotificationFrequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case immediately
        case daily
        case weekly
        case monthly
        case other(String)
    }
}

extension Auth0.UpdateBreachedPasswordDetectionSettingsResponseContent {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case enhanced
        case other(String)
    }
}
