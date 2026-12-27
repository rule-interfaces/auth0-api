public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidateExperimentResponseContent: Hashable, Sendable, JSON.Coded {
        public var isValid: Bool
        public var errors: [Auth0.ExperimentValidationError]

        public init(isValid: Bool, errors: [Auth0.ExperimentValidationError]) {
            self.isValid = isValid
            self.errors = errors
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListVariationsResponseContent: Hashable, Sendable, JSON.Coded {
        public var variations: [Auth0.Variation]

        public init(variations: [Auth0.Variation]) {
            self.variations = variations
        }
    }
}
