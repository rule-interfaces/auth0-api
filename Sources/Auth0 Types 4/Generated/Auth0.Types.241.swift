public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormBlockDivider: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let category: Auth0.FormBlockDivider.Category
        public let type: Auth0.FormBlockDivider.TypeValue
        public var config: Auth0.FormBlockDividerConfig?

        public init(id: String, config: Auth0.FormBlockDividerConfig? = nil) {
            self.id = id
            self.config = config
            self.category = .block
            self.type = .divider
        }

        private init(id: String, category: Auth0.FormBlockDivider.Category, type: Auth0.FormBlockDivider.TypeValue, config: Auth0.FormBlockDividerConfig?) {
            self.id = id
            self.category = category
            self.type = type
            self.config = config
        }
    }
}

extension Auth0.FormBlockDivider.Category {
    public var description: String { rawValue }
}

extension Auth0.FormBlockDivider.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.FormBlockDivider {
    public enum Category: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case block = "BLOCK"
    }
}

extension Auth0.FormBlockDivider {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case divider = "DIVIDER"
    }
}
