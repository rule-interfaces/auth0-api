public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsernameValidation: Hashable, Sendable, JSON.Coded {
        public var minLength: Double?
        public var maxLength: Double?
        public var allowedTypes: Auth0.UsernameAllowedTypes?

        public init(minLength: Double? = nil, maxLength: Double? = nil, allowedTypes: Auth0.UsernameAllowedTypes? = nil) {
            self.minLength = minLength
            self.maxLength = maxLength
            self.allowedTypes = allowedTypes
        }
    }
}
