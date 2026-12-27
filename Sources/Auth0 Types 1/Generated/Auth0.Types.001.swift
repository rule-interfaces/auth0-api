public import Coder
public import Form
import Form_IETF_RFC_4291
import Form_IETF_RFC_791
public import IETF_RFC_4291
public import IETF_RFC_791

extension Auth0 {
    public indirect enum AnomalyIPFormatForm: Hashable, Sendable, Form.Coded {
        case ipv4(Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>)
        case ipv6(Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>)
        case other(String)
    }
}

extension Auth0.AnomalyIPFormatForm {
    public static var fields: Auth0.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Auth0.read(Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>.fields, node) { return .ipv4(value) }
                if let value = Auth0.read(Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>.fields, node) { return .ipv6(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .ipv4(let value): try Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>.fields.serialize(value, into: &node)
                case .ipv6(let value): try Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}
