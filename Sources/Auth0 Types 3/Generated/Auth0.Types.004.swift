public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientOIDCBackchannelLogoutSettings: Hashable, Sendable, JSON.Coded {
        public var backchannelLogoutUrls: [String]?
        public var backchannelLogoutInitiators: Auth0.ClientOIDCBackchannelLogoutInitiators?
        public var backchannelLogoutSessionMetadata: Auth0.ClientOIDCBackchannelLogoutSessionMetadata?
        @Rest
        public var additional: [String: JSON]

        public init(
            backchannelLogoutUrls: [String]? = nil,
            backchannelLogoutInitiators: Auth0.ClientOIDCBackchannelLogoutInitiators? = nil,
            backchannelLogoutSessionMetadata: Auth0.ClientOIDCBackchannelLogoutSessionMetadata? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.backchannelLogoutUrls = backchannelLogoutUrls
            self.backchannelLogoutInitiators = backchannelLogoutInitiators
            self.backchannelLogoutSessionMetadata = backchannelLogoutSessionMetadata
            self.additional = additional
        }
    }
}
