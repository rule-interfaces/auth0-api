public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormBlockRichText: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let category: Auth0.FormBlockRichText.Category
        public let type: Auth0.FormBlockRichText.TypeValue
        public var config: Auth0.FormBlockRichTextConfig?

        public init(id: String, config: Auth0.FormBlockRichTextConfig? = nil) {
            self.id = id
            self.config = config
            self.category = .block
            self.type = .richText
        }

        private init(id: String, category: Auth0.FormBlockRichText.Category, type: Auth0.FormBlockRichText.TypeValue, config: Auth0.FormBlockRichTextConfig?) {
            self.id = id
            self.category = category
            self.type = type
            self.config = config
        }
    }
}

extension Auth0.FormBlockRichText.Category {
    public var description: String { rawValue }
}

extension Auth0.FormBlockRichText.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.FormBlockRichText {
    public enum Category: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case block = "BLOCK"
    }
}

extension Auth0.FormBlockRichText {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case richText = "RICH_TEXT"
    }
}
