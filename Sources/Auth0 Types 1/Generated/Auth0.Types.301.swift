public import Coder
public import Domain
public import IETF_RFC_9562
public import JSON
import JSON_Domain
import JSON_IETF_RFC_9562

extension Auth0 {
    public enum EventStreamCloudEventConnectionDeletedPreviousObject7OptionsTenantDomain: Hashable, Sendable, JSON.Coded {
        indirect case hostname(Coder::Coder.Text<Domain::Domain>)
        indirect case uuid(Coder::Coder.Text<IETF.RFC.`9562`.UUID>)
        case other(JSON)
    }
}

extension Auth0.EventStreamCloudEventConnectionDeletedPreviousObject7OptionsTenantDomain {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .hostname(try Coder::Coder.Text<Domain::Domain>.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .uuid(try Coder::Coder.Text<IETF.RFC.`9562`.UUID>.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .hostname(let value): try Coder::Coder.Text<Domain::Domain>.coder.json(value)
                case .uuid(let value): try Coder::Coder.Text<IETF.RFC.`9562`.UUID>.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
