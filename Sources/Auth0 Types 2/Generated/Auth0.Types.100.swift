public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerifyEmailTicketResponseContent: Hashable, Sendable, JSON.Coded {
        public var ticket: String
        @Rest
        public var additional: [String: JSON]

        public init(ticket: String, additional: [String: JSON] = [:]) {
            self.ticket = ticket
            self.additional = additional
        }
    }
}
