public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CimdValidationResult: Hashable, Sendable, JSON.Coded {
        public var valid: Bool
        public var violations: [String]
        public var warnings: [String]
        @Rest
        public var additional: [String: JSON]

        public init(valid: Bool, violations: [String], warnings: [String], additional: [String: JSON] = [:]) {
            self.valid = valid
            self.violations = violations
            self.warnings = warnings
            self.additional = additional
        }
    }
}
