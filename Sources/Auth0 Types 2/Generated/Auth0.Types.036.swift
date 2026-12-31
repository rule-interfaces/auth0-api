public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetGuardianEnrollmentResponseContent: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: Auth0.GetGuardianEnrollmentResponseContent.Status?
        public var name: String?
        public var identifier: String?
        public var phoneNumber: String?
        public var enrolledAt: String?
        public var lastAuth: String?

        public init(
            id: String,
            status: Auth0.GetGuardianEnrollmentResponseContent.Status? = nil,
            name: String? = nil,
            identifier: String? = nil,
            phoneNumber: String? = nil,
            enrolledAt: String? = nil,
            lastAuth: String? = nil
        ) {
            self.id = id
            self.status = status
            self.name = name
            self.identifier = identifier
            self.phoneNumber = phoneNumber
            self.enrolledAt = enrolledAt
            self.lastAuth = lastAuth
        }
    }
}

extension Auth0.GetGuardianEnrollmentResponseContent.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "confirmed": .confirmed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .confirmed: "confirmed"
        case .other(let value): value
        }
    }
}

extension Auth0.GetGuardianEnrollmentResponseContent {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case confirmed
        case other(String)
    }
}
