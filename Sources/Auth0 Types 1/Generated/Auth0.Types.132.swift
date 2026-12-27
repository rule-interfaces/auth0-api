public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DomainVerificationMethod: Hashable, Sendable, JSON.Coded {
        public var name: Auth0.DomainVerificationMethod.Name
        public var record: String
        public var domain: String?

        public init(name: Auth0.DomainVerificationMethod.Name, record: String, domain: String? = nil) {
            self.name = name
            self.record = record
            self.domain = domain
        }
    }
}

extension Auth0.DomainVerificationMethod.Name {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cname": .cname
            case "txt": .txt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cname: "cname"
        case .txt: "txt"
        case .other(let value): value
        }
    }
}

extension Auth0.DomainVerificationMethod {
    public enum Name: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cname
        case txt
        case other(String)
    }
}
