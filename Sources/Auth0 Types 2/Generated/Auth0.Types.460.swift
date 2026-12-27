public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormBlockJumpButtonConfigStyle: Hashable, Sendable, JSON.Coded {
        public var backgroundColor: String?

        public init(backgroundColor: String? = nil) {
            self.backgroundColor = backgroundColor
        }
    }
}
