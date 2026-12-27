public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_4
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeployActionVersionResponseContent: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var actionId: String?
        public var code: String?
        public var dependencies: [Auth0.ActionVersionDependency]?
        public var deployed: Bool?
        public var runtime: String?
        public var secrets: [Auth0.ActionSecretResponse]?
        public var status: Auth0.DeployActionVersionResponseContent.Status?
        public var number: Double?
        public var errors: [Auth0.ActionError]?
        public var action: Auth0.ActionBase?
        public var builtAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var supportedTriggers: [Auth0.ActionTrigger]?
        public var modules: [Auth0.ActionModuleReference]?

        public init(
            id: String? = nil,
            actionId: String? = nil,
            code: String? = nil,
            dependencies: [Auth0.ActionVersionDependency]? = nil,
            deployed: Bool? = nil,
            runtime: String? = nil,
            secrets: [Auth0.ActionSecretResponse]? = nil,
            status: Auth0.DeployActionVersionResponseContent.Status? = nil,
            number: Double? = nil,
            errors: [Auth0.ActionError]? = nil,
            action: Auth0.ActionBase? = nil,
            builtAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            supportedTriggers: [Auth0.ActionTrigger]? = nil,
            modules: [Auth0.ActionModuleReference]? = nil
        ) {
            self.id = id
            self.actionId = actionId
            self.code = code
            self.dependencies = dependencies
            self.deployed = deployed
            self.runtime = runtime
            self.secrets = secrets
            self.status = status
            self.number = number
            self.errors = errors
            self.action = action
            self.builtAt = builtAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.supportedTriggers = supportedTriggers
            self.modules = modules
        }
    }
}

extension Auth0.DeployActionVersionResponseContent.Status {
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

extension Auth0.DeployActionVersionResponseContent {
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
