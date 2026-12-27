public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSelfServiceProfileSsoTicketResponseContent: Hashable, Sendable, JSON.Coded {
        public var ticket: String?

        public init(ticket: String? = nil) {
            self.ticket = ticket
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DailyStats: Hashable, Sendable, JSON.Coded {
        public var date: String?
        public var logins: Int64?
        public var signups: Int64?
        public var leakedPasswords: Int64?
        public var updatedAt: String?
        public var createdAt: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            date: String? = nil,
            logins: Int64? = nil,
            signups: Int64? = nil,
            leakedPasswords: Int64? = nil,
            updatedAt: String? = nil,
            createdAt: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.date = date
            self.logins = logins
            self.signups = signups
            self.leakedPasswords = leakedPasswords
            self.updatedAt = updatedAt
            self.createdAt = createdAt
            self.additional = additional
        }
    }
}
