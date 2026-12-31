public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionTelegramSendMessageParams: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var chatId: String
        public var text: String

        public init(connectionId: String, chatId: String, text: String) {
            self.connectionId = connectionId
            self.chatId = chatId
            self.text = text
        }
    }
}
