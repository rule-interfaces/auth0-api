public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormFieldTelConfigStrings: Hashable, Sendable, JSON.Coded {
        public var filterPlaceholder: String?

        public init(filterPlaceholder: String? = nil) {
            self.filterPlaceholder = filterPlaceholder
        }
    }
}
