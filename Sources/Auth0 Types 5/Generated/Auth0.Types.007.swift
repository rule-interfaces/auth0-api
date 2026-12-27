public import Auth0_Types_1
public import Auth0_Types_2
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RollbackActionModuleResponseContent: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var code: String?
        public var dependencies: [Auth0.ActionModuleDependency]?
        public var secrets: [Auth0.ActionModuleSecret]?
        public var actionsUsingModuleTotal: Int64?
        public var allChangesPublished: Bool?
        public var latestVersionNumber: Int64?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var latestVersion: Auth0.ActionModuleVersionReference?

        public init(
            id: String? = nil,
            name: String? = nil,
            code: String? = nil,
            dependencies: [Auth0.ActionModuleDependency]? = nil,
            secrets: [Auth0.ActionModuleSecret]? = nil,
            actionsUsingModuleTotal: Int64? = nil,
            allChangesPublished: Bool? = nil,
            latestVersionNumber: Int64? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            latestVersion: Auth0.ActionModuleVersionReference? = nil
        ) {
            self.id = id
            self.name = name
            self.code = code
            self.dependencies = dependencies
            self.secrets = secrets
            self.actionsUsingModuleTotal = actionsUsingModuleTotal
            self.allChangesPublished = allChangesPublished
            self.latestVersionNumber = latestVersionNumber
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.latestVersion = latestVersion
        }
    }
}
