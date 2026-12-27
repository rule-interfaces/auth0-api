import Coder_Macros
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientAddonSalesforceSandboxAPI: Hashable, Sendable, JSON.Coded {
        public var clientid: String?
        public var principal: String?
        @Named("communityName")
        public var communityName: String?
        public var communityUrlSection: String?
        @Rest
        public var additional: [String: JSON]

        public init(clientid: String? = nil, principal: String? = nil, communityName: String? = nil, communityUrlSection: String? = nil, additional: [String: JSON] = [:]) {
            self.clientid = clientid
            self.principal = principal
            self.communityName = communityName
            self.communityUrlSection = communityUrlSection
            self.additional = additional
        }
    }
}
