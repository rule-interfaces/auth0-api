public import Auth0_Types_1
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateActionModuleVersionResponseContent: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var moduleId: String?
        public var versionNumber: Int64?
        public var code: String?
        public var secrets: [Auth0.ActionModuleSecret]?
        public var dependencies: [Auth0.ActionModuleDependency]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String? = nil,
            moduleId: String? = nil,
            versionNumber: Int64? = nil,
            code: String? = nil,
            secrets: [Auth0.ActionModuleSecret]? = nil,
            dependencies: [Auth0.ActionModuleDependency]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.moduleId = moduleId
            self.versionNumber = versionNumber
            self.code = code
            self.secrets = secrets
            self.dependencies = dependencies
            self.createdAt = createdAt
        }
    }
}
