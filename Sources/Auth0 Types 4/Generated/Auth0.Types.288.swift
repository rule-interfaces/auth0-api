public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormBlockJumpButtonConfig: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var nextNode: Auth0.FormNodePointer
        public var style: Auth0.FormBlockJumpButtonConfigStyle?

        public init(text: String, nextNode: Auth0.FormNodePointer, style: Auth0.FormBlockJumpButtonConfigStyle? = nil) {
            self.text = text
            self.nextNode = nextNode
            self.style = style
        }
    }
}
