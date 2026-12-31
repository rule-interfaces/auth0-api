public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormFieldCardsConfig: Hashable, Sendable, JSON.Coded {
        public var hideLabels: Bool?
        public var multiple: Bool?
        public var options: [Auth0.FormFieldCardsConfigOption]?
        public var defaultValue: JSON?

        public init(hideLabels: Bool? = nil, multiple: Bool? = nil, options: [Auth0.FormFieldCardsConfigOption]? = nil, defaultValue: JSON? = nil) {
            self.hideLabels = hideLabels
            self.multiple = multiple
            self.options = options
            self.defaultValue = defaultValue
        }
    }
}
