public import Auth0_Contracts_1
public import Auth0_Contracts_2
public import Auth0_Contracts_3
public import Auth0_Contracts_4
public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Auth0Contracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var actions: Auth0Contracts1.Actions { get }
            var agents: Auth0Contracts1.Agents { get }
            var anomaly: Auth0Contracts1.Anomaly { get }
            var attackProtection: Auth0Contracts1.AttackProtection { get }
            var branding: Auth0Contracts1.Branding { get }
            var clientGrants: Auth0Contracts1.ClientGrants { get }
            var clients: Auth0Contracts1.Clients { get }
            var connectionProfiles: Auth0Contracts1.ConnectionProfiles { get }
            var connections: Auth0Contracts1.Connections { get }
            var connectionsDirectoryProvisionings: Auth0Contracts2.ConnectionsDirectoryProvisionings { get }
            var connectionsScimConfigurations: Auth0Contracts2.ConnectionsScimConfigurations { get }
            var customDomains: Auth0Contracts2.CustomDomains { get }
            var deviceCredentials: Auth0Contracts2.DeviceCredentials { get }
            var emailTemplates: Auth0Contracts2.EmailTemplates { get }
            var emails: Auth0Contracts2.Emails { get }
            var eventStreams: Auth0Contracts2.EventStreams { get }
            var events: Auth0Contracts2.Events { get }
            var experimentation: Auth0Contracts2.Experimentation { get }
            var flows: Auth0Contracts2.Flows { get }
            var forms: Auth0Contracts2.Forms { get }
            var grants: Auth0Contracts2.Grants { get }
            var groups: Auth0Contracts2.Groups { get }
            var guardian: Auth0Contracts2.Guardian { get }
            var hooks: Auth0Contracts3.Hooks { get }
            var jobs: Auth0Contracts3.Jobs { get }
            var keys: Auth0Contracts3.Keys { get }
            var logStreams: Auth0Contracts3.LogStreams { get }
            var logs: Auth0Contracts3.Logs { get }
            var networkAcls: Auth0Contracts3.NetworkAcls { get }
            var organizations: Auth0Contracts3.Organizations { get }
            var prompts: Auth0Contracts3.Prompts { get }
            var rateLimitPolicies: Auth0Contracts3.RateLimitPolicies { get }
            var refreshTokens: Auth0Contracts3.RefreshTokens { get }
            var resourceServers: Auth0Contracts3.ResourceServers { get }
            var riskAssessments: Auth0Contracts4.RiskAssessments { get }
            var roles: Auth0Contracts4.Roles { get }
            var rules: Auth0Contracts4.Rules { get }
            var rulesConfigs: Auth0Contracts4.RulesConfigs { get }
            var selfServiceProfiles: Auth0Contracts4.SelfServiceProfiles { get }
            var sessions: Auth0Contracts4.Sessions { get }
            var stats: Auth0Contracts4.Stats { get }
            var supplementalSignals: Auth0Contracts4.SupplementalSignals { get }
            var tenants: Auth0Contracts4.Tenants { get }
            var tickets: Auth0Contracts4.Tickets { get }
            var tokenExchangeProfiles: Auth0Contracts4.TokenExchangeProfiles { get }
            var userAttributeProfiles: Auth0Contracts4.UserAttributeProfiles { get }
            var userBlocks: Auth0Contracts4.UserBlocks { get }
            var users: Auth0Contracts4.Users { get }
            var usersByEmail: Auth0Contracts4.UsersByEmail { get }
            var verifiableCredentials: Auth0Contracts4.VerifiableCredentials { get }
        }
    }
}

extension Auth0Contracts.API: HTTP.Interface {}

extension Auth0Contracts.API {
    public typealias Actions = Auth0Contracts1.Actions
}

extension Auth0Contracts.API {
    public typealias Agents = Auth0Contracts1.Agents
}

extension Auth0Contracts.API {
    public typealias Anomaly = Auth0Contracts1.Anomaly
}

extension Auth0Contracts.API {
    public typealias AttackProtection = Auth0Contracts1.AttackProtection
}

extension Auth0Contracts.API {
    public typealias Branding = Auth0Contracts1.Branding
}

extension Auth0Contracts.API {
    public typealias ClientGrants = Auth0Contracts1.ClientGrants
}

extension Auth0Contracts.API {
    public typealias Clients = Auth0Contracts1.Clients
}

extension Auth0Contracts.API {
    public typealias ConnectionProfiles = Auth0Contracts1.ConnectionProfiles
}

extension Auth0Contracts.API {
    public typealias Connections = Auth0Contracts1.Connections
}

extension Auth0Contracts.API {
    public typealias ConnectionsDirectoryProvisionings = Auth0Contracts2.ConnectionsDirectoryProvisionings
}

extension Auth0Contracts.API {
    public typealias ConnectionsScimConfigurations = Auth0Contracts2.ConnectionsScimConfigurations
}

extension Auth0Contracts.API {
    public typealias CustomDomains = Auth0Contracts2.CustomDomains
}

extension Auth0Contracts.API {
    public typealias DeviceCredentials = Auth0Contracts2.DeviceCredentials
}

extension Auth0Contracts.API {
    public typealias EmailTemplates = Auth0Contracts2.EmailTemplates
}

extension Auth0Contracts.API {
    public typealias Emails = Auth0Contracts2.Emails
}

extension Auth0Contracts.API {
    public typealias EventStreams = Auth0Contracts2.EventStreams
}

extension Auth0Contracts.API {
    public typealias Events = Auth0Contracts2.Events
}

extension Auth0Contracts.API {
    public typealias Experimentation = Auth0Contracts2.Experimentation
}

extension Auth0Contracts.API {
    public typealias Flows = Auth0Contracts2.Flows
}

extension Auth0Contracts.API {
    public typealias Forms = Auth0Contracts2.Forms
}

extension Auth0Contracts.API {
    public typealias Grants = Auth0Contracts2.Grants
}

extension Auth0Contracts.API {
    public typealias Groups = Auth0Contracts2.Groups
}

extension Auth0Contracts.API {
    public typealias Guardian = Auth0Contracts2.Guardian
}

extension Auth0Contracts.API {
    public typealias Hooks = Auth0Contracts3.Hooks
}

extension Auth0Contracts.API {
    public typealias Jobs = Auth0Contracts3.Jobs
}

extension Auth0Contracts.API {
    public typealias Keys = Auth0Contracts3.Keys
}

extension Auth0Contracts.API {
    public typealias LogStreams = Auth0Contracts3.LogStreams
}

extension Auth0Contracts.API {
    public typealias Logs = Auth0Contracts3.Logs
}

extension Auth0Contracts.API {
    public typealias NetworkAcls = Auth0Contracts3.NetworkAcls
}

extension Auth0Contracts.API {
    public typealias Organizations = Auth0Contracts3.Organizations
}

extension Auth0Contracts.API {
    public typealias Prompts = Auth0Contracts3.Prompts
}

extension Auth0Contracts.API {
    public typealias RateLimitPolicies = Auth0Contracts3.RateLimitPolicies
}

extension Auth0Contracts.API {
    public typealias RefreshTokens = Auth0Contracts3.RefreshTokens
}

extension Auth0Contracts.API {
    public typealias ResourceServers = Auth0Contracts3.ResourceServers
}

extension Auth0Contracts.API {
    public typealias RiskAssessments = Auth0Contracts4.RiskAssessments
}

extension Auth0Contracts.API {
    public typealias Roles = Auth0Contracts4.Roles
}

extension Auth0Contracts.API {
    public typealias Rules = Auth0Contracts4.Rules
}

extension Auth0Contracts.API {
    public typealias RulesConfigs = Auth0Contracts4.RulesConfigs
}

extension Auth0Contracts.API {
    public typealias SelfServiceProfiles = Auth0Contracts4.SelfServiceProfiles
}

extension Auth0Contracts.API {
    public typealias Sessions = Auth0Contracts4.Sessions
}

extension Auth0Contracts.API {
    public typealias Stats = Auth0Contracts4.Stats
}

extension Auth0Contracts.API {
    public typealias SupplementalSignals = Auth0Contracts4.SupplementalSignals
}

extension Auth0Contracts.API {
    public typealias Tenants = Auth0Contracts4.Tenants
}

extension Auth0Contracts.API {
    public typealias Tickets = Auth0Contracts4.Tickets
}

extension Auth0Contracts.API {
    public typealias TokenExchangeProfiles = Auth0Contracts4.TokenExchangeProfiles
}

extension Auth0Contracts.API {
    public typealias UserAttributeProfiles = Auth0Contracts4.UserAttributeProfiles
}

extension Auth0Contracts.API {
    public typealias UserBlocks = Auth0Contracts4.UserBlocks
}

extension Auth0Contracts.API {
    public typealias Users = Auth0Contracts4.Users
}

extension Auth0Contracts.API {
    public typealias UsersByEmail = Auth0Contracts4.UsersByEmail
}

extension Auth0Contracts.API {
    public typealias VerifiableCredentials = Auth0Contracts4.VerifiableCredentials
}
