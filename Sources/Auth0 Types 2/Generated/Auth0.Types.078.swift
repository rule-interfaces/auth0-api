public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateSettingsResponseContent: Hashable, Sendable, JSON.Coded {
        public var universalLoginExperience: Auth0.UpdateSettingsResponseContent.UniversalLoginExperience?
        public var identifierFirst: Bool?
        public var webauthnPlatformFirstFactor: Bool?
        @Rest
        public var additional: [String: JSON]

        public init(
            universalLoginExperience: Auth0.UpdateSettingsResponseContent.UniversalLoginExperience? = nil,
            identifierFirst: Bool? = nil,
            webauthnPlatformFirstFactor: Bool? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.universalLoginExperience = universalLoginExperience
            self.identifierFirst = identifierFirst
            self.webauthnPlatformFirstFactor = webauthnPlatformFirstFactor
            self.additional = additional
        }
    }
}

extension Auth0.UpdateSettingsResponseContent.UniversalLoginExperience {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "new": .new
            case "classic": .classic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .new: "new"
        case .classic: "classic"
        case .other(let value): value
        }
    }
}

extension Auth0.UpdateSettingsResponseContent {
    public enum UniversalLoginExperience: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case new
        case classic
        case other(String)
    }
}
