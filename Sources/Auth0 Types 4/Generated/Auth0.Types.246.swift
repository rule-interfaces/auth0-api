public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormBlockPreviousButton: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let category: Auth0.FormBlockPreviousButton.Category
        public let type: Auth0.FormBlockPreviousButton.TypeValue
        public var config: Auth0.FormBlockPreviousButtonConfig

        public init(id: String, config: Auth0.FormBlockPreviousButtonConfig) {
            self.id = id
            self.config = config
            self.category = .block
            self.type = .previousButton
        }

        private init(id: String, category: Auth0.FormBlockPreviousButton.Category, type: Auth0.FormBlockPreviousButton.TypeValue, config: Auth0.FormBlockPreviousButtonConfig) {
            self.id = id
            self.category = category
            self.type = type
            self.config = config
        }
    }
}

extension Auth0.FormBlockPreviousButton.Category {
    public var description: String { rawValue }
}

extension Auth0.FormBlockPreviousButton.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.FormBlockPreviousButton {
    public enum Category: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case block = "BLOCK"
    }
}

extension Auth0.FormBlockPreviousButton {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case previousButton = "PREVIOUS_BUTTON"
    }
}
