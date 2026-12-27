public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormBlockResendButtonConfig: Hashable, Sendable, JSON.Coded {
        public var activeText: String
        public var buttonText: String
        public var waitingText: String
        public var flowId: String
        public var textAlignment: Auth0.FormBlockResendButtonConfig.TextAlignment?
        public var maxAttempts: Double?
        public var waitingTime: Double?

        public init(
            activeText: String,
            buttonText: String,
            waitingText: String,
            flowId: String,
            textAlignment: Auth0.FormBlockResendButtonConfig.TextAlignment? = nil,
            maxAttempts: Double? = nil,
            waitingTime: Double? = nil
        ) {
            self.activeText = activeText
            self.buttonText = buttonText
            self.waitingText = waitingText
            self.flowId = flowId
            self.textAlignment = textAlignment
            self.maxAttempts = maxAttempts
            self.waitingTime = waitingTime
        }
    }
}

extension Auth0.FormBlockResendButtonConfig.TextAlignment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LEFT": .left
            case "CENTER": .center
            case "RIGHT": .right
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .left: "LEFT"
        case .center: "CENTER"
        case .right: "RIGHT"
        case .other(let value): value
        }
    }
}

extension Auth0.FormBlockResendButtonConfig {
    public enum TextAlignment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case left
        case center
        case right
        case other(String)
    }
}
