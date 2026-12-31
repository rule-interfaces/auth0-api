public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateConnectionResponseContent: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var displayName: String?
        public var options: JSON?
        public var id: String?
        public var strategy: String?
        public var realms: [String]?
        public var enabledClients: [String]?
        public var isDomainConnection: Bool?
        public var showAsButton: Bool?
        public var metadata: [String: String?]?
        public var authentication: Auth0.ConnectionAuthenticationPurpose?
        public var connectedAccounts: Auth0.ConnectionConnectedAccountsPurpose?
        public var crossAppAccessRequestingApp: Auth0.CrossAppAccessRequestingApp?
        public var crossAppAccessResourceApp: Auth0.CrossAppAccessResourceApp?

        public init(
            name: String? = nil,
            displayName: String? = nil,
            options: JSON? = nil,
            id: String? = nil,
            strategy: String? = nil,
            realms: [String]? = nil,
            enabledClients: [String]? = nil,
            isDomainConnection: Bool? = nil,
            showAsButton: Bool? = nil,
            metadata: [String: String?]? = nil,
            authentication: Auth0.ConnectionAuthenticationPurpose? = nil,
            connectedAccounts: Auth0.ConnectionConnectedAccountsPurpose? = nil,
            crossAppAccessRequestingApp: Auth0.CrossAppAccessRequestingApp? = nil,
            crossAppAccessResourceApp: Auth0.CrossAppAccessResourceApp? = nil
        ) {
            self.name = name
            self.displayName = displayName
            self.options = options
            self.id = id
            self.strategy = strategy
            self.realms = realms
            self.enabledClients = enabledClients
            self.isDomainConnection = isDomainConnection
            self.showAsButton = showAsButton
            self.metadata = metadata
            self.authentication = authentication
            self.connectedAccounts = connectedAccounts
            self.crossAppAccessRequestingApp = crossAppAccessRequestingApp
            self.crossAppAccessResourceApp = crossAppAccessResourceApp
        }
    }
}
