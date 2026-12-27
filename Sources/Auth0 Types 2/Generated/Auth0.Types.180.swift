public import Auth0_Types_1
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339

extension Auth0 {
    public enum RefreshTokenDate: Hashable, Sendable, JSON.Coded {
        indirect case text(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>)
        indirect case refreshTokenDateObject(JSON)
        case other(JSON)
    }
}

extension Auth0.RefreshTokenDate {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.coder.parse(json: json)) }
                if json.isObject { return .refreshTokenDateObject(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.coder.json(value)
                case .refreshTokenDateObject(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
