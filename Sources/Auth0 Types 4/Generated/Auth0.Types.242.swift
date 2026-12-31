public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormBlockHtml: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let category: Auth0.FormBlockHtml.Category
        public let type: Auth0.FormBlockHtml.TypeValue
        public var config: Auth0.FormBlockHtmlConfig?

        public init(id: String, config: Auth0.FormBlockHtmlConfig? = nil) {
            self.id = id
            self.config = config
            self.category = .block
            self.type = .html
        }

        private init(id: String, category: Auth0.FormBlockHtml.Category, type: Auth0.FormBlockHtml.TypeValue, config: Auth0.FormBlockHtmlConfig?) {
            self.id = id
            self.category = category
            self.type = type
            self.config = config
        }
    }
}

extension Auth0.FormBlockHtml.Category {
    public var description: String { rawValue }
}

extension Auth0.FormBlockHtml.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.FormBlockHtml {
    public enum Category: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case block = "BLOCK"
    }
}

extension Auth0.FormBlockHtml {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case html = "HTML"
    }
}
