public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventConnectionCreatedPreviousObject3OptionsAssertionDecryptionSettings: Hashable, Sendable, JSON.Coded {
        public let algorithmProfile: Auth0.EventStreamCloudEventConnectionCreatedPreviousObject3OptionsAssertionDecryptionSettings.AlgorithmProfile
        public var algorithmExceptions: [String]?

        public init(algorithmExceptions: [String]? = nil) {
            self.algorithmExceptions = algorithmExceptions
            self.algorithmProfile = .v2026minusOne
        }

        private init(algorithmProfile: Auth0.EventStreamCloudEventConnectionCreatedPreviousObject3OptionsAssertionDecryptionSettings.AlgorithmProfile, algorithmExceptions: [String]?) {
            self.algorithmProfile = algorithmProfile
            self.algorithmExceptions = algorithmExceptions
        }
    }
}

extension Auth0.EventStreamCloudEventConnectionCreatedPreviousObject3OptionsAssertionDecryptionSettings.AlgorithmProfile {
    public var description: String { rawValue }
}

extension Auth0.EventStreamCloudEventConnectionCreatedPreviousObject3OptionsAssertionDecryptionSettings {
    public enum AlgorithmProfile: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v2026minusOne = "v2026-1"
    }
}
