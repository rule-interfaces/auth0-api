public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateGuardianEnrollmentTicketResponseContent: Hashable, Sendable, JSON.Coded {
        public var ticketId: String?
        public var ticketUrl: String?
        @Rest
        public var additional: [String: JSON]

        public init(ticketId: String? = nil, ticketUrl: String? = nil, additional: [String: JSON] = [:]) {
            self.ticketId = ticketId
            self.ticketUrl = ticketUrl
            self.additional = additional
        }
    }
}
