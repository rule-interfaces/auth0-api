public import Auth0_Types_1
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateExperimentResponseContent: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var featureFlagId: String
        public var authenticationFlow: String
        public var allocationStrategy: Auth0.UpdateExperimentResponseContent.AllocationStrategy
        public var status: Auth0.UpdateExperimentResponseContent.Status
        public var isValid: Bool
        public var allocations: [Auth0.AllocationItem]
        public var editableFields: [String]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?
        public var featureFlagName: String?
        public var defaultConfig: Auth0.UpdateExperimentResponseContent.DefaultConfig?
        public var featureFlagSnapshot: JSON?
        public var levels: [Int64]?
        public var currentLevel: Int64?
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            name: String,
            featureFlagId: String,
            authenticationFlow: String,
            allocationStrategy: Auth0.UpdateExperimentResponseContent.AllocationStrategy,
            status: Auth0.UpdateExperimentResponseContent.Status,
            isValid: Bool,
            allocations: [Auth0.AllocationItem],
            editableFields: [String],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil,
            featureFlagName: String? = nil,
            defaultConfig: Auth0.UpdateExperimentResponseContent.DefaultConfig? = nil,
            featureFlagSnapshot: JSON? = nil,
            levels: [Int64]? = nil,
            currentLevel: Int64? = nil,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.name = name
            self.featureFlagId = featureFlagId
            self.authenticationFlow = authenticationFlow
            self.allocationStrategy = allocationStrategy
            self.status = status
            self.isValid = isValid
            self.allocations = allocations
            self.editableFields = editableFields
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.featureFlagName = featureFlagName
            self.defaultConfig = defaultConfig
            self.featureFlagSnapshot = featureFlagSnapshot
            self.levels = levels
            self.currentLevel = currentLevel
            self.startedAt = startedAt
            self.endedAt = endedAt
        }
    }
}

extension Auth0.UpdateExperimentResponseContent.AllocationStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "percentage": .percentage
            case "segment": .segment
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .percentage: "percentage"
        case .segment: "segment"
        case .other(let value): value
        }
    }
}

extension Auth0.UpdateExperimentResponseContent.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "active": .active
            case "paused": .paused
            case "completed": .completed
            case "archived": .archived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .active: "active"
        case .paused: "paused"
        case .completed: "completed"
        case .archived: "archived"
        case .other(let value): value
        }
    }
}

extension Auth0.UpdateExperimentResponseContent.DefaultConfig {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tenant": .tenant
            case "flag": .flag
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tenant: "tenant"
        case .flag: "flag"
        case .other(let value): value
        }
    }
}

extension Auth0.UpdateExperimentResponseContent {
    public enum AllocationStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case percentage
        case segment
        case other(String)
    }
}

extension Auth0.UpdateExperimentResponseContent {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case active
        case paused
        case completed
        case archived
        case other(String)
    }
}

extension Auth0.UpdateExperimentResponseContent {
    public enum DefaultConfig: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tenant
        case flag
        case other(String)
    }
}
