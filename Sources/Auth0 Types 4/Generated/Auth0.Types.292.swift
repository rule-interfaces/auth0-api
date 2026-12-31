public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormFieldChoiceConfig: Hashable, Sendable, JSON.Coded {
        public var multiple: Bool?
        public var options: [Auth0.FormFieldChoiceConfigOption]?
        public var allowOther: Auth0.FormFieldChoiceConfigAllowOther?
        public var defaultValue: JSON?

        public init(multiple: Bool? = nil, options: [Auth0.FormFieldChoiceConfigOption]? = nil, allowOther: Auth0.FormFieldChoiceConfigAllowOther? = nil, defaultValue: JSON? = nil) {
            self.multiple = multiple
            self.options = options
            self.allowOther = allowOther
            self.defaultValue = defaultValue
        }
    }
}
