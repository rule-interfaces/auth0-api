public import Auth0_Types_1
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormBlockJumpButton: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let category: Auth0.FormBlockJumpButton.Category
        public let type: Auth0.FormBlockJumpButton.TypeValue
        public var config: Auth0.FormBlockJumpButtonConfig

        public init(id: String, config: Auth0.FormBlockJumpButtonConfig) {
            self.id = id
            self.config = config
            self.category = .block
            self.type = .jumpButton
        }

        private init(id: String, category: Auth0.FormBlockJumpButton.Category, type: Auth0.FormBlockJumpButton.TypeValue, config: Auth0.FormBlockJumpButtonConfig) {
            self.id = id
            self.category = category
            self.type = type
            self.config = config
        }
    }
}

extension Auth0.FormBlockJumpButton.Category {
    public var description: String { rawValue }
}

extension Auth0.FormBlockJumpButton.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.FormBlockJumpButton {
    public enum Category: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case block = "BLOCK"
    }
}

extension Auth0.FormBlockJumpButton {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jumpButton = "JUMP_BUTTON"
    }
}
