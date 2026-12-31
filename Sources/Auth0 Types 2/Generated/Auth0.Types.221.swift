public import Auth0_Types_1
public import Coder
public import IETF_RFC_791
public import JSON
import JSON_IETF_RFC_791

extension Auth0 {
    public enum NetworkACLMatchConnectingIpv4Cidr: Hashable, Sendable, JSON.Coded {
        indirect case ipv4(Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>)
        indirect case cidr(String)
        case other(JSON)
    }
}

extension Auth0.NetworkACLMatchConnectingIpv4Cidr {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .ipv4(try Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .cidr(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ipv4(let value): try Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>.coder.json(value)
                case .cidr(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
