public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationRelease: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var trigger: Auth0.ActionTrigger?
        public var semver: Auth0.IntegrationSemVer?
        public var requiredSecrets: [Auth0.IntegrationRequiredParam]?
        public var requiredConfiguration: [Auth0.IntegrationRequiredParam]?
        @Rest
        public var additional: [String: JSON]

        public init(
            id: String? = nil,
            trigger: Auth0.ActionTrigger? = nil,
            semver: Auth0.IntegrationSemVer? = nil,
            requiredSecrets: [Auth0.IntegrationRequiredParam]? = nil,
            requiredConfiguration: [Auth0.IntegrationRequiredParam]? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.id = id
            self.trigger = trigger
            self.semver = semver
            self.requiredSecrets = requiredSecrets
            self.requiredConfiguration = requiredConfiguration
            self.additional = additional
        }
    }
}
