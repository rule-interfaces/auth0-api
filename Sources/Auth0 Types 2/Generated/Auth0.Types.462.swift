public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormFieldCardsConfigOption: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var label: String
        public var imageUrl: String

        public init(value: String, label: String, imageUrl: String) {
            self.value = value
            self.label = label
            self.imageUrl = imageUrl
        }
    }
}
