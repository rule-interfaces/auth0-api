public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionWhatsappSendMessageParams: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var senderId: String
        public var recipientNumber: String
        public var type: Auth0.FlowActionWhatsappSendMessageParams.TypeValue
        public var payload: Auth0.FlowActionWhatsappSendMessageParamsPayload

        public init(
            connectionId: String,
            senderId: String,
            recipientNumber: String,
            type: Auth0.FlowActionWhatsappSendMessageParams.TypeValue,
            payload: Auth0.FlowActionWhatsappSendMessageParamsPayload
        ) {
            self.connectionId = connectionId
            self.senderId = senderId
            self.recipientNumber = recipientNumber
            self.type = type
            self.payload = payload
        }
    }
}

extension Auth0.FlowActionWhatsappSendMessageParams.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUDIO": .audio
            case "CONTACTS": .contacts
            case "DOCUMENT": .document
            case "IMAGE": .image
            case "INTERACTIVE": .interactive
            case "LOCATION": .location
            case "STICKER": .sticker
            case "TEMPLATE": .template
            case "TEXT": .text
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .audio: "AUDIO"
        case .contacts: "CONTACTS"
        case .document: "DOCUMENT"
        case .image: "IMAGE"
        case .interactive: "INTERACTIVE"
        case .location: "LOCATION"
        case .sticker: "STICKER"
        case .template: "TEMPLATE"
        case .text: "TEXT"
        case .other(let value): value
        }
    }
}

extension Auth0.FlowActionWhatsappSendMessageParams {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case audio
        case contacts
        case document
        case image
        case interactive
        case location
        case sticker
        case template
        case text
        case other(String)
    }
}
