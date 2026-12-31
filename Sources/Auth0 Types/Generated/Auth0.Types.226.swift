public import Auth0_Types_1
public import Auth0_Types_4
public import Auth0_Types_5
public import JSON

extension Auth0 {
    public enum FormBlock: Hashable, Sendable, JSON.Coded {
        indirect case formBlockDivider(Auth0.FormBlockDivider)
        indirect case formBlockHtml(Auth0.FormBlockHtml)
        indirect case formBlockImage(Auth0.FormBlockImage)
        indirect case formBlockJumpButton(Auth0.FormBlockJumpButton)
        indirect case formBlockResendButton(Auth0.FormBlockResendButton)
        indirect case formBlockNextButton(Auth0.FormBlockNextButton)
        indirect case formBlockPreviousButton(Auth0.FormBlockPreviousButton)
        indirect case formBlockRichText(Auth0.FormBlockRichText)
        case other(JSON)
    }
}

extension Auth0.FormBlock {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["category"] == .string("BLOCK") && json["type"] == .string("JUMP_BUTTON") {
                    return .formBlockJumpButton(try Auth0.FormBlockJumpButton.coder.parse(json: json))
                }
                if json.isObject && json["category"] == .string("BLOCK") && json["type"] == .string("RESEND_BUTTON") {
                    return .formBlockResendButton(try Auth0.FormBlockResendButton.coder.parse(json: json))
                }
                if json.isObject && json["category"] == .string("BLOCK") && json["type"] == .string("NEXT_BUTTON") {
                    return .formBlockNextButton(try Auth0.FormBlockNextButton.coder.parse(json: json))
                }
                if json.isObject && json["category"] == .string("BLOCK") && json["type"] == .string("PREVIOUS_BUTTON") {
                    return .formBlockPreviousButton(try Auth0.FormBlockPreviousButton.coder.parse(json: json))
                }
                if json.isObject && json["category"] == .string("BLOCK") && json["type"] == .string("DIVIDER") { return .formBlockDivider(try Auth0.FormBlockDivider.coder.parse(json: json)) }
                if json.isObject && json["category"] == .string("BLOCK") && json["type"] == .string("HTML") { return .formBlockHtml(try Auth0.FormBlockHtml.coder.parse(json: json)) }
                if json.isObject && json["category"] == .string("BLOCK") && json["type"] == .string("IMAGE") { return .formBlockImage(try Auth0.FormBlockImage.coder.parse(json: json)) }
                if json.isObject && json["category"] == .string("BLOCK") && json["type"] == .string("RICH_TEXT") { return .formBlockRichText(try Auth0.FormBlockRichText.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .formBlockDivider(let value): try Auth0.FormBlockDivider.coder.json(value)
                case .formBlockHtml(let value): try Auth0.FormBlockHtml.coder.json(value)
                case .formBlockImage(let value): try Auth0.FormBlockImage.coder.json(value)
                case .formBlockJumpButton(let value): try Auth0.FormBlockJumpButton.coder.json(value)
                case .formBlockResendButton(let value): try Auth0.FormBlockResendButton.coder.json(value)
                case .formBlockNextButton(let value): try Auth0.FormBlockNextButton.coder.json(value)
                case .formBlockPreviousButton(let value): try Auth0.FormBlockPreviousButton.coder.json(value)
                case .formBlockRichText(let value): try Auth0.FormBlockRichText.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
