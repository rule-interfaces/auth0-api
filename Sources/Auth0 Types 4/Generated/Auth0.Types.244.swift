public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormBlockResendButton: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let category: Auth0.FormBlockResendButton.Category
        public let type: Auth0.FormBlockResendButton.TypeValue
        public var config: Auth0.FormBlockResendButtonConfig

        public init(id: String, config: Auth0.FormBlockResendButtonConfig) {
            self.id = id
            self.config = config
            self.category = .block
            self.type = .resendButton
        }

        private init(id: String, category: Auth0.FormBlockResendButton.Category, type: Auth0.FormBlockResendButton.TypeValue, config: Auth0.FormBlockResendButtonConfig) {
            self.id = id
            self.category = category
            self.type = type
            self.config = config
        }
    }
}

extension Auth0.FormBlockResendButton.Category {
    public var description: String { rawValue }
}

extension Auth0.FormBlockResendButton.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.FormBlockResendButton {
    public enum Category: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case block = "BLOCK"
    }
}

extension Auth0.FormBlockResendButton {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case resendButton = "RESEND_BUTTON"
    }
}
