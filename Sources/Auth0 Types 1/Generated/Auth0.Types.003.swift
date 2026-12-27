public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionModuleReference: Hashable, Sendable, JSON.Coded {
        public var moduleId: String?
        public var moduleName: String?
        public var moduleVersionId: String?
        public var moduleVersionNumber: Int64?

        public init(moduleId: String? = nil, moduleName: String? = nil, moduleVersionId: String? = nil, moduleVersionNumber: Int64? = nil) {
            self.moduleId = moduleId
            self.moduleName = moduleName
            self.moduleVersionId = moduleVersionId
            self.moduleVersionNumber = moduleVersionNumber
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionModuleSecretRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var value: String

        public init(name: String, value: String) {
            self.name = name
            self.value = value
        }
    }
}
