public import Auth0_Types_1
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionSlackPostMessageParams: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var text: String?
        public var attachments: [Auth0.FlowActionSlackPostMessageParamsAttachment]?

        public init(connectionId: String, text: String? = nil, attachments: [Auth0.FlowActionSlackPostMessageParamsAttachment]? = nil) {
            self.connectionId = connectionId
            self.text = text
            self.attachments = attachments
        }
    }
}
