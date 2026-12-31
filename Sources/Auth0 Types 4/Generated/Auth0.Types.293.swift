public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormFieldDropdownConfig: Hashable, Sendable, JSON.Coded {
        public var multiple: Bool?
        public var options: [Auth0.FormFieldDropdownConfigOption]?
        public var defaultValue: JSON?
        public var placeholder: String?

        public init(multiple: Bool? = nil, options: [Auth0.FormFieldDropdownConfigOption]? = nil, defaultValue: JSON? = nil, placeholder: String? = nil) {
            self.multiple = multiple
            self.options = options
            self.defaultValue = defaultValue
            self.placeholder = placeholder
        }
    }
}
