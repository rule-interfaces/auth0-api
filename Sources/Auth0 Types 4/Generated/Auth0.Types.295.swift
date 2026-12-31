public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormFieldTelConfig: Hashable, Sendable, JSON.Coded {
        public var defaultValue: String?
        public var placeholder: String?
        public var minLength: Int64?
        public var maxLength: Int64?
        public var countryPicker: Bool?
        public var strings: Auth0.FormFieldTelConfigStrings?

        public init(
            defaultValue: String? = nil,
            placeholder: String? = nil,
            minLength: Int64? = nil,
            maxLength: Int64? = nil,
            countryPicker: Bool? = nil,
            strings: Auth0.FormFieldTelConfigStrings? = nil
        ) {
            self.defaultValue = defaultValue
            self.placeholder = placeholder
            self.minLength = minLength
            self.maxLength = maxLength
            self.countryPicker = countryPicker
            self.strings = strings
        }
    }
}
