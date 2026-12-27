public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_4
public import Auth0_Types_5
public import JSON

extension Auth0 {
    public enum FormField: Hashable, Sendable, JSON.Coded {
        indirect case formFieldBoolean(Auth0.FormFieldBoolean)
        indirect case formFieldCards(Auth0.FormFieldCards)
        indirect case formFieldChoice(Auth0.FormFieldChoice)
        indirect case formFieldCustom(Auth0.FormFieldCustom)
        indirect case formFieldDate(Auth0.FormFieldDate)
        indirect case formFieldDropdown(Auth0.FormFieldDropdown)
        indirect case formFieldEmail(Auth0.FormFieldEmail)
        indirect case formFieldFile(Auth0.FormFieldFile)
        indirect case formFieldLegal(Auth0.FormFieldLegal)
        indirect case formFieldNumber(Auth0.FormFieldNumber)
        indirect case formFieldPassword(Auth0.FormFieldPassword)
        indirect case formFieldPayment(Auth0.FormFieldPayment)
        indirect case formFieldSocial(Auth0.FormFieldSocial)
        indirect case formFieldTel(Auth0.FormFieldTel)
        indirect case formFieldText(Auth0.FormFieldText)
        indirect case formFieldUrl(Auth0.FormFieldUrl)
        case other(JSON)
    }
}

extension Auth0.FormField {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["category"] == .string("FIELD") && json["type"] == .string("BOOLEAN") { return .formFieldBoolean(try Auth0.FormFieldBoolean.coder.parse(json: json)) }
                if json.isObject && json["category"] == .string("FIELD") && json["type"] == .string("CUSTOM") { return .formFieldCustom(try Auth0.FormFieldCustom.coder.parse(json: json)) }
                if json.isObject && json["category"] == .string("FIELD") && json["type"] == .string("DATE") { return .formFieldDate(try Auth0.FormFieldDate.coder.parse(json: json)) }
                if json.isObject && json["category"] == .string("FIELD") && json["type"] == .string("PASSWORD") { return .formFieldPassword(try Auth0.FormFieldPassword.coder.parse(json: json)) }
                if json.isObject && json["category"] == .string("FIELD") && json["type"] == .string("PAYMENT") { return .formFieldPayment(try Auth0.FormFieldPayment.coder.parse(json: json)) }
                if json.isObject && json["category"] == .string("FIELD") && json["type"] == .string("CARDS") { return .formFieldCards(try Auth0.FormFieldCards.coder.parse(json: json)) }
                if json.isObject && json["category"] == .string("FIELD") && json["type"] == .string("CHOICE") { return .formFieldChoice(try Auth0.FormFieldChoice.coder.parse(json: json)) }
                if json.isObject && json["category"] == .string("FIELD") && json["type"] == .string("DROPDOWN") { return .formFieldDropdown(try Auth0.FormFieldDropdown.coder.parse(json: json)) }
                if json.isObject && json["category"] == .string("FIELD") && json["type"] == .string("EMAIL") { return .formFieldEmail(try Auth0.FormFieldEmail.coder.parse(json: json)) }
                if json.isObject && json["category"] == .string("FIELD") && json["type"] == .string("FILE") { return .formFieldFile(try Auth0.FormFieldFile.coder.parse(json: json)) }
                if json.isObject && json["category"] == .string("FIELD") && json["type"] == .string("LEGAL") { return .formFieldLegal(try Auth0.FormFieldLegal.coder.parse(json: json)) }
                if json.isObject && json["category"] == .string("FIELD") && json["type"] == .string("NUMBER") { return .formFieldNumber(try Auth0.FormFieldNumber.coder.parse(json: json)) }
                if json.isObject && json["category"] == .string("FIELD") && json["type"] == .string("SOCIAL") { return .formFieldSocial(try Auth0.FormFieldSocial.coder.parse(json: json)) }
                if json.isObject && json["category"] == .string("FIELD") && json["type"] == .string("TEL") { return .formFieldTel(try Auth0.FormFieldTel.coder.parse(json: json)) }
                if json.isObject && json["category"] == .string("FIELD") && json["type"] == .string("TEXT") { return .formFieldText(try Auth0.FormFieldText.coder.parse(json: json)) }
                if json.isObject && json["category"] == .string("FIELD") && json["type"] == .string("URL") { return .formFieldUrl(try Auth0.FormFieldUrl.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .formFieldBoolean(let value): try Auth0.FormFieldBoolean.coder.json(value)
                case .formFieldCards(let value): try Auth0.FormFieldCards.coder.json(value)
                case .formFieldChoice(let value): try Auth0.FormFieldChoice.coder.json(value)
                case .formFieldCustom(let value): try Auth0.FormFieldCustom.coder.json(value)
                case .formFieldDate(let value): try Auth0.FormFieldDate.coder.json(value)
                case .formFieldDropdown(let value): try Auth0.FormFieldDropdown.coder.json(value)
                case .formFieldEmail(let value): try Auth0.FormFieldEmail.coder.json(value)
                case .formFieldFile(let value): try Auth0.FormFieldFile.coder.json(value)
                case .formFieldLegal(let value): try Auth0.FormFieldLegal.coder.json(value)
                case .formFieldNumber(let value): try Auth0.FormFieldNumber.coder.json(value)
                case .formFieldPassword(let value): try Auth0.FormFieldPassword.coder.json(value)
                case .formFieldPayment(let value): try Auth0.FormFieldPayment.coder.json(value)
                case .formFieldSocial(let value): try Auth0.FormFieldSocial.coder.json(value)
                case .formFieldTel(let value): try Auth0.FormFieldTel.coder.json(value)
                case .formFieldText(let value): try Auth0.FormFieldText.coder.json(value)
                case .formFieldUrl(let value): try Auth0.FormFieldUrl.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
