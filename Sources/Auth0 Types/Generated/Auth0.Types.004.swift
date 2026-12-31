public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_5
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateActionResponseContent: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var supportedTriggers: [Auth0.ActionTrigger]?
        public var allChangesDeployed: Bool?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var code: String?
        public var dependencies: [Auth0.ActionVersionDependency]?
        public var runtime: String?
        public var secrets: [Auth0.ActionSecretResponse]?
        public var deployedVersion: Auth0.ActionDeployedVersion?
        public var installedIntegrationId: String?
        public var integration: Auth0.Integration?
        public var status: Auth0.CreateActionResponseContent.Status?
        public var builtAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deploy: Bool?
        public var modules: [Auth0.ActionModuleReference]?

        @inline(never)
        public init(
            id: String? = nil,
            name: String? = nil,
            supportedTriggers: [Auth0.ActionTrigger]? = nil,
            allChangesDeployed: Bool? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            code: String? = nil,
            dependencies: [Auth0.ActionVersionDependency]? = nil,
            runtime: String? = nil,
            secrets: [Auth0.ActionSecretResponse]? = nil,
            deployedVersion: Auth0.ActionDeployedVersion? = nil,
            installedIntegrationId: String? = nil,
            integration: Auth0.Integration? = nil,
            status: Auth0.CreateActionResponseContent.Status? = nil,
            builtAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deploy: Bool? = nil,
            modules: [Auth0.ActionModuleReference]? = nil
        ) {
            self.id = id
            self.name = name
            self.supportedTriggers = supportedTriggers
            self.allChangesDeployed = allChangesDeployed
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.code = code
            self.dependencies = dependencies
            self.runtime = runtime
            self.secrets = secrets
            self.deployedVersion = deployedVersion
            self.installedIntegrationId = installedIntegrationId
            self.integration = integration
            self.status = status
            self.builtAt = builtAt
            self.deploy = deploy
            self.modules = modules
        }
    }
}

extension Auth0.CreateActionResponseContent.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "building": .building
            case "packaged": .packaged
            case "built": .built
            case "retrying": .retrying
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .building: "building"
        case .packaged: "packaged"
        case .built: "built"
        case .retrying: "retrying"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Auth0.CreateActionResponseContent {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case building
        case packaged
        case built
        case retrying
        case failed
        case other(String)
    }
}
