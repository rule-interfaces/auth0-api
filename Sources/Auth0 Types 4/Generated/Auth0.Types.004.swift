public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetBotDetectionSettingsResponseContent: Hashable, Sendable, JSON.Coded {
        public var botDetectionLevel: Auth0.GetBotDetectionSettingsResponseContent.BotDetectionLevel
        public var challengePasswordPolicy: Auth0.GetBotDetectionSettingsResponseContent.ChallengePasswordPolicy
        public var challengePasswordlessPolicy: Auth0.GetBotDetectionSettingsResponseContent.ChallengePasswordlessPolicy
        public var challengePasswordResetPolicy: Auth0.GetBotDetectionSettingsResponseContent.ChallengePasswordResetPolicy
        public var allowlist: [Auth0.BotDetectionIPAddressOrCidrBlock]
        public var monitoringModeEnabled: Bool

        public init(
            botDetectionLevel: Auth0.GetBotDetectionSettingsResponseContent.BotDetectionLevel,
            challengePasswordPolicy: Auth0.GetBotDetectionSettingsResponseContent.ChallengePasswordPolicy,
            challengePasswordlessPolicy: Auth0.GetBotDetectionSettingsResponseContent.ChallengePasswordlessPolicy,
            challengePasswordResetPolicy: Auth0.GetBotDetectionSettingsResponseContent.ChallengePasswordResetPolicy,
            allowlist: [Auth0.BotDetectionIPAddressOrCidrBlock],
            monitoringModeEnabled: Bool
        ) {
            self.botDetectionLevel = botDetectionLevel
            self.challengePasswordPolicy = challengePasswordPolicy
            self.challengePasswordlessPolicy = challengePasswordlessPolicy
            self.challengePasswordResetPolicy = challengePasswordResetPolicy
            self.allowlist = allowlist
            self.monitoringModeEnabled = monitoringModeEnabled
        }
    }
}

extension Auth0.GetBotDetectionSettingsResponseContent.BotDetectionLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension Auth0.GetBotDetectionSettingsResponseContent.ChallengePasswordPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "never": .never
            case "when_risky": .whenRisky
            case "always": .always
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .never: "never"
        case .whenRisky: "when_risky"
        case .always: "always"
        case .other(let value): value
        }
    }
}

extension Auth0.GetBotDetectionSettingsResponseContent.ChallengePasswordlessPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "never": .never
            case "when_risky": .whenRisky
            case "always": .always
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .never: "never"
        case .whenRisky: "when_risky"
        case .always: "always"
        case .other(let value): value
        }
    }
}

extension Auth0.GetBotDetectionSettingsResponseContent.ChallengePasswordResetPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "never": .never
            case "when_risky": .whenRisky
            case "always": .always
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .never: "never"
        case .whenRisky: "when_risky"
        case .always: "always"
        case .other(let value): value
        }
    }
}

extension Auth0.GetBotDetectionSettingsResponseContent {
    public enum BotDetectionLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(String)
    }
}

extension Auth0.GetBotDetectionSettingsResponseContent {
    public enum ChallengePasswordPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case never
        case whenRisky
        case always
        case other(String)
    }
}

extension Auth0.GetBotDetectionSettingsResponseContent {
    public enum ChallengePasswordlessPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case never
        case whenRisky
        case always
        case other(String)
    }
}

extension Auth0.GetBotDetectionSettingsResponseContent {
    public enum ChallengePasswordResetPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case never
        case whenRisky
        case always
        case other(String)
    }
}
