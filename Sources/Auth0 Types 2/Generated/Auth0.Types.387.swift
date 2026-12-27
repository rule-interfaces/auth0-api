public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormBlockPreviousButtonConfig: Hashable, Sendable, JSON.Coded {
        public var text: String

        public init(text: String) {
            self.text = text
        }
    }
}
