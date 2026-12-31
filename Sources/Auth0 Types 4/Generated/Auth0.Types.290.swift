public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormFieldBooleanConfig: Hashable, Sendable, JSON.Coded {
        public var defaultValue: Bool?
        public var options: Auth0.FormFieldBooleanConfigOptions?

        public init(defaultValue: Bool? = nil, options: Auth0.FormFieldBooleanConfigOptions? = nil) {
            self.defaultValue = defaultValue
            self.options = options
        }
    }
}
