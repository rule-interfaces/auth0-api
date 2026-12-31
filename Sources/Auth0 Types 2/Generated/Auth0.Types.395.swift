public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormFieldEmailConfig: Hashable, Sendable, JSON.Coded {
        public var defaultValue: String?
        public var placeholder: String?

        public init(defaultValue: String? = nil, placeholder: String? = nil) {
            self.defaultValue = defaultValue
            self.placeholder = placeholder
        }
    }
}
