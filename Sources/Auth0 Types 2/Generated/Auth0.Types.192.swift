public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelfServiceProfileBrandingColors: Hashable, Sendable, JSON.Coded {
        public var primary: String
        @Rest
        public var additional: [String: JSON]

        public init(primary: String, additional: [String: JSON] = [:]) {
            self.primary = primary
            self.additional = additional
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelfServiceProfileSsoTicketGoogleWorkspaceConfig: Hashable, Sendable, JSON.Coded {
        public var syncUsers: Bool
        public var syncGroups: Bool?

        public init(syncUsers: Bool, syncGroups: Bool? = nil) {
            self.syncUsers = syncUsers
            self.syncGroups = syncGroups
        }
    }
}
