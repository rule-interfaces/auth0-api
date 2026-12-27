public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExpressConfigurationOrNull: Hashable, Sendable, JSON.Coded {
        public var initiateLoginUriTemplate: String
        public var userAttributeProfileId: String
        public var connectionProfileId: String
        public var enableClient: Bool
        public var enableOrganization: Bool
        public var oktaOinClientId: String
        public var adminLoginDomain: String
        public var linkedClients: [Auth0.LinkedClientConfiguration]?
        public var oinSubmissionId: String?

        public init(
            initiateLoginUriTemplate: String,
            userAttributeProfileId: String,
            connectionProfileId: String,
            enableClient: Bool,
            enableOrganization: Bool,
            oktaOinClientId: String,
            adminLoginDomain: String,
            linkedClients: [Auth0.LinkedClientConfiguration]? = nil,
            oinSubmissionId: String? = nil
        ) {
            self.initiateLoginUriTemplate = initiateLoginUriTemplate
            self.userAttributeProfileId = userAttributeProfileId
            self.connectionProfileId = connectionProfileId
            self.enableClient = enableClient
            self.enableOrganization = enableOrganization
            self.oktaOinClientId = oktaOinClientId
            self.adminLoginDomain = adminLoginDomain
            self.linkedClients = linkedClients
            self.oinSubmissionId = oinSubmissionId
        }
    }
}
