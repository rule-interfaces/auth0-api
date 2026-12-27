public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_4
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts1.AttackProtection {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BotDetection: BotDetection.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Auth0.Failure) -> Auth0.GetBotDetectionSettingsResponseContent
            func update(_ request: Auth0Contracts1.AttackProtection.BotDetection.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateBotDetectionSettingsResponseContent
        }
    }
}

extension Auth0Contracts1.AttackProtection.BotDetection: HTTP.Interface {}

extension Auth0Contracts1.AttackProtection.BotDetection.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/attack-protection/bot-detection"
    }
}

extension Auth0Contracts1.AttackProtection.BotDetection.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/attack-protection/bot-detection"
        HTTP.Body.json(Auth0Contracts1.AttackProtection.BotDetection.Request.Update.self)
    }
}

extension Auth0Contracts1.AttackProtection.BotDetection {
    public enum Request {}
}

extension Auth0Contracts1.AttackProtection.BotDetection.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var botDetectionLevel: Auth0Contracts1.AttackProtection.BotDetection.Request.Update.BotDetectionLevel?
        public var challengePasswordPolicy: Auth0Contracts1.AttackProtection.BotDetection.Request.Update.ChallengePasswordPolicy?
        public var challengePasswordlessPolicy: Auth0Contracts1.AttackProtection.BotDetection.Request.Update.ChallengePasswordlessPolicy?
        public var challengePasswordResetPolicy: Auth0Contracts1.AttackProtection.BotDetection.Request.Update.ChallengePasswordResetPolicy?
        public var allowlist: [Auth0.BotDetectionIPAddressOrCidrBlock]?
        public var monitoringModeEnabled: Bool?

        public init(
            botDetectionLevel: Auth0Contracts1.AttackProtection.BotDetection.Request.Update.BotDetectionLevel? = nil,
            challengePasswordPolicy: Auth0Contracts1.AttackProtection.BotDetection.Request.Update.ChallengePasswordPolicy? = nil,
            challengePasswordlessPolicy: Auth0Contracts1.AttackProtection.BotDetection.Request.Update.ChallengePasswordlessPolicy? = nil,
            challengePasswordResetPolicy: Auth0Contracts1.AttackProtection.BotDetection.Request.Update.ChallengePasswordResetPolicy? = nil,
            allowlist: [Auth0.BotDetectionIPAddressOrCidrBlock]? = nil,
            monitoringModeEnabled: Bool? = nil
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

extension Auth0Contracts1.AttackProtection.BotDetection.Request.Update.BotDetectionLevel {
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

extension Auth0Contracts1.AttackProtection.BotDetection.Request.Update.ChallengePasswordPolicy {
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

extension Auth0Contracts1.AttackProtection.BotDetection.Request.Update.ChallengePasswordlessPolicy {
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

extension Auth0Contracts1.AttackProtection.BotDetection.Request.Update.ChallengePasswordResetPolicy {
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

extension Auth0Contracts1.AttackProtection.BotDetection.Request.Update {
    public enum BotDetectionLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(String)
    }
}

extension Auth0Contracts1.AttackProtection.BotDetection.Request.Update {
    public enum ChallengePasswordPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case never
        case whenRisky
        case always
        case other(String)
    }
}

extension Auth0Contracts1.AttackProtection.BotDetection.Request.Update {
    public enum ChallengePasswordlessPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case never
        case whenRisky
        case always
        case other(String)
    }
}

extension Auth0Contracts1.AttackProtection.BotDetection.Request.Update {
    public enum ChallengePasswordResetPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case never
        case whenRisky
        case always
        case other(String)
    }
}
