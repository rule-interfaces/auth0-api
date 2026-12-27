public import Auth0_Types_1
public import Auth0_Types_4
public import JSON

extension Auth0 {
    public enum FormWidget: Hashable, Sendable, JSON.Coded {
        indirect case formWidgetAuth0VerifiableCredentials(Auth0.FormWidgetAuth0VerifiableCredentials)
        indirect case formWidgetGMapsAddress(Auth0.FormWidgetGMapsAddress)
        indirect case formWidgetRecaptcha(Auth0.FormWidgetRecaptcha)
        case other(JSON)
    }
}

extension Auth0.FormWidget {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["category"] == .string("WIDGET") && json["type"] == .string("AUTH0_VERIFIABLE_CREDENTIALS") {
                    return .formWidgetAuth0VerifiableCredentials(try Auth0.FormWidgetAuth0VerifiableCredentials.coder.parse(json: json))
                }
                if json.isObject && json["category"] == .string("WIDGET") && json["type"] == .string("GMAPS_ADDRESS") {
                    return .formWidgetGMapsAddress(try Auth0.FormWidgetGMapsAddress.coder.parse(json: json))
                }
                if json.isObject && json["category"] == .string("WIDGET") && json["type"] == .string("RECAPTCHA") {
                    return .formWidgetRecaptcha(try Auth0.FormWidgetRecaptcha.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .formWidgetAuth0VerifiableCredentials(let value): try Auth0.FormWidgetAuth0VerifiableCredentials.coder.json(value)
                case .formWidgetGMapsAddress(let value): try Auth0.FormWidgetGMapsAddress.coder.json(value)
                case .formWidgetRecaptcha(let value): try Auth0.FormWidgetRecaptcha.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
