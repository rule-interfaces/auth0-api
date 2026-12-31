public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DomainVerification: Hashable, Sendable, JSON.Coded {
        public var methods: [Auth0.DomainVerificationMethod]?
        public var status: Auth0.DomainVerification.Status?
        public var errorMsg: String?
        public var lastVerifiedAt: String?

        public init(methods: [Auth0.DomainVerificationMethod]? = nil, status: Auth0.DomainVerification.Status? = nil, errorMsg: String? = nil, lastVerifiedAt: String? = nil) {
            self.methods = methods
            self.status = status
            self.errorMsg = errorMsg
            self.lastVerifiedAt = lastVerifiedAt
        }
    }
}

extension Auth0.DomainVerification.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "verified": .verified
            case "pending": .pending
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .verified: "verified"
        case .pending: "pending"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Auth0.DomainVerification {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case verified
        case pending
        case failed
        case other(String)
    }
}
