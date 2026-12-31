public import Auth0_Types_1
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelfServiceProfileSsoTicketConnectionConfig: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var displayName: String?
        public var isDomainConnection: Bool?
        public var showAsButton: Bool?
        public var metadata: [String: String?]?
        public var options: Auth0.SelfServiceProfileSsoTicketConnectionOptions?

        public init(
            name: String,
            displayName: String? = nil,
            isDomainConnection: Bool? = nil,
            showAsButton: Bool? = nil,
            metadata: [String: String?]? = nil,
            options: Auth0.SelfServiceProfileSsoTicketConnectionOptions? = nil
        ) {
            self.name = name
            self.displayName = displayName
            self.isDomainConnection = isDomainConnection
            self.showAsButton = showAsButton
            self.metadata = metadata
            self.options = options
        }
    }
}
