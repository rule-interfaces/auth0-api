public import Auth0_Types_1
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionModuleVersionReference: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var versionNumber: Int64?
        public var code: String?
        public var dependencies: [Auth0.ActionModuleDependency]?
        public var secrets: [Auth0.ActionModuleSecret]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String? = nil,
            versionNumber: Int64? = nil,
            code: String? = nil,
            dependencies: [Auth0.ActionModuleDependency]? = nil,
            secrets: [Auth0.ActionModuleSecret]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.versionNumber = versionNumber
            self.code = code
            self.dependencies = dependencies
            self.secrets = secrets
            self.createdAt = createdAt
        }
    }
}
