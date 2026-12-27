public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionPasskeyOptions: Hashable, Sendable, JSON.Coded {
        public var challengeUi: Auth0.ConnectionPasskeyOptions.ChallengeUi?
        public var progressiveEnrollmentEnabled: Bool?
        public var localEnrollmentEnabled: Bool?

        public init(challengeUi: Auth0.ConnectionPasskeyOptions.ChallengeUi? = nil, progressiveEnrollmentEnabled: Bool? = nil, localEnrollmentEnabled: Bool? = nil) {
            self.challengeUi = challengeUi
            self.progressiveEnrollmentEnabled = progressiveEnrollmentEnabled
            self.localEnrollmentEnabled = localEnrollmentEnabled
        }
    }
}

extension Auth0.ConnectionPasskeyOptions.ChallengeUi {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "both": .both
            case "autofill": .autofill
            case "button": .button
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .both: "both"
        case .autofill: "autofill"
        case .button: "button"
        case .other(let value): value
        }
    }
}

extension Auth0.ConnectionPasskeyOptions {
    public enum ChallengeUi: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case both
        case autofill
        case button
        case other(String)
    }
}
