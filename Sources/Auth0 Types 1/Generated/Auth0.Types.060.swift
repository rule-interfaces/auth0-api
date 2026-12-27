public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BreachedPasswordDetectionPreUserRegistrationStage: Hashable, Sendable, JSON.Coded {
        public var shields: [Auth0.BreachedPasswordDetectionPreUserRegistrationStage.Shields]?

        public init(shields: [Auth0.BreachedPasswordDetectionPreUserRegistrationStage.Shields]? = nil) {
            self.shields = shields
        }
    }
}

extension Auth0.BreachedPasswordDetectionPreUserRegistrationStage.Shields {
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

extension Auth0.BreachedPasswordDetectionPreUserRegistrationStage {
    public enum Shields: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case adminNotification
        case other(String)
    }
}
