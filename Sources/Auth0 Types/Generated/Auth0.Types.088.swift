public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListUserSessionsPaginatedResponseContent: Hashable, Sendable, JSON.Coded {
        public var sessions: [Auth0.SessionResponseContent]?
        public var next: String?
        @Rest
        public var additional: [String: JSON]

        public init(sessions: [Auth0.SessionResponseContent]? = nil, next: String? = nil, additional: [String: JSON] = [:]) {
            self.sessions = sessions
            self.next = next
            self.additional = additional
        }
    }
}
