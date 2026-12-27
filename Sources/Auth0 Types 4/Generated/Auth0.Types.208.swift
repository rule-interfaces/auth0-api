public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionSlackPostMessageParamsAttachment: Hashable, Sendable, JSON.Coded {
        public var color: Auth0.FlowActionSlackPostMessageParamsAttachment.Color?
        public var pretext: String?
        public var text: String?
        public var fields: [Auth0.FlowActionSlackPostMessageParamsAttachmentField]?

        public init(
            color: Auth0.FlowActionSlackPostMessageParamsAttachment.Color? = nil,
            pretext: String? = nil,
            text: String? = nil,
            fields: [Auth0.FlowActionSlackPostMessageParamsAttachmentField]? = nil
        ) {
            self.color = color
            self.pretext = pretext
            self.text = text
            self.fields = fields
        }
    }
}

extension Auth0.FlowActionSlackPostMessageParamsAttachment.Color {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GOOD": .good
            case "WARNING": .warning
            case "DANGER": .danger
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .good: "GOOD"
        case .warning: "WARNING"
        case .danger: "DANGER"
        case .other(let value): value
        }
    }
}

extension Auth0.FlowActionSlackPostMessageParamsAttachment {
    public enum Color: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case good
        case warning
        case danger
        case other(String)
    }
}
