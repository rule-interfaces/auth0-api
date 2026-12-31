public import Auth0_Types_1
public import Coder
public import IETF_RFC_4291
public import IETF_RFC_791
public import JSON
import JSON_IETF_RFC_4291
import JSON_IETF_RFC_791

extension Auth0 {
    public enum TokenVaultPrivilegedAccessIpAllowlistEntry: Hashable, Sendable, JSON.Coded {
        indirect case ipv4(Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>)
        indirect case ipv6(Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>)
        indirect case cidr(String)
        indirect case ipv6Cidr(String)
        case other(JSON)
    }
}

extension Auth0.TokenVaultPrivilegedAccessIpAllowlistEntry {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .ipv4(try Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .ipv6(try Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .cidr(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .ipv6Cidr(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ipv4(let value): try Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>.coder.json(value)
                case .ipv6(let value): try Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>.coder.json(value)
                case .cidr(let value): try String.coder.json(value)
                case .ipv6Cidr(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
