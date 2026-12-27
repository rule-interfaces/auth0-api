public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateSuspiciousIPThrottlingSettingsResponseContent: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var shields: [Auth0.UpdateSuspiciousIPThrottlingSettingsResponseContent.Shields]?
        public var allowlist: [Auth0.SuspiciousIPThrottlingAllowlistItem]?
        public var stage: Auth0.SuspiciousIPThrottlingStage?

        public init(
            enabled: Bool? = nil,
            shields: [Auth0.UpdateSuspiciousIPThrottlingSettingsResponseContent.Shields]? = nil,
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

extension Auth0.UpdateSuspiciousIPThrottlingSettingsResponseContent.Shields {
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

extension Auth0.UpdateSuspiciousIPThrottlingSettingsResponseContent {
    public enum Shields: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case adminNotification
        case other(String)
    }
}
