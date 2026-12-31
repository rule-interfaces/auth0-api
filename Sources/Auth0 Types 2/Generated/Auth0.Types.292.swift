public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionSlackPostMessageParamsAttachmentField: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var value: String?
        public var short: Bool?

        public init(title: String, value: String? = nil, short: Bool? = nil) {
            self.title = title
            self.value = value
            self.short = short
        }
    }
}
