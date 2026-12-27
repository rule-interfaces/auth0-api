public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceServerProofOfPossession: Hashable, Sendable, JSON.Coded {
        public var mechanism: Auth0.ResourceServerProofOfPossession.Mechanism
        public var required: Bool
        public var requiredFor: Auth0.ResourceServerProofOfPossession.RequiredFor?

        public init(mechanism: Auth0.ResourceServerProofOfPossession.Mechanism, required: Bool, requiredFor: Auth0.ResourceServerProofOfPossession.RequiredFor? = nil) {
            self.mechanism = mechanism
            self.required = required
            self.requiredFor = requiredFor
        }
    }
}

extension Auth0.ResourceServerProofOfPossession.Mechanism {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mtls": .mtls
            case "dpop": .dpop
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mtls: "mtls"
        case .dpop: "dpop"
        case .other(let value): value
        }
    }
}

extension Auth0.ResourceServerProofOfPossession.RequiredFor {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "public_clients": .publicClients
            case "all_clients": .allClients
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .publicClients: "public_clients"
        case .allClients: "all_clients"
        case .other(let value): value
        }
    }
}

extension Auth0.ResourceServerProofOfPossession {
    public enum Mechanism: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mtls
        case dpop
        case other(String)
    }
}

extension Auth0.ResourceServerProofOfPossession {
    public enum RequiredFor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case publicClients
        case allClients
        case other(String)
    }
}
