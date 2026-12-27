public import Auth0_Types_1
public import Coder
public import Email
import Email_JSON
public import JSON

extension Auth0 {
    public enum FlowActionAuth0SendEmailParamsFromEmail: Hashable, Sendable, JSON.Coded {
        indirect case email(Coder::Coder.Text<Email::Email.Address>)
        indirect case formsExpression(String)
        case other(JSON)
    }
}

extension Auth0.FlowActionAuth0SendEmailParamsFromEmail {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .email(try Coder::Coder.Text<Email::Email.Address>.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .formsExpression(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .email(let value): try Coder::Coder.Text<Email::Email.Address>.coder.json(value)
                case .formsExpression(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
