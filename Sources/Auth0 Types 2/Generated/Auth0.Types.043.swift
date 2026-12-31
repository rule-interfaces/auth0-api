public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetGuardianFactorsProviderPhoneTwilioResponseContent: Hashable, Sendable, JSON.Coded {
        public var from: String?
        public var messagingServiceSid: String?
        public var authToken: String?
        public var sid: String?

        public init(from: String? = nil, messagingServiceSid: String? = nil, authToken: String? = nil, sid: String? = nil) {
            self.from = from
            self.messagingServiceSid = messagingServiceSid
            self.authToken = authToken
            self.sid = sid
        }
    }
}
