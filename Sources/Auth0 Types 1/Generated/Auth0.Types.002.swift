public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionVersionDependency: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var version: String?
        public var registryUrl: String?

        public init(name: String? = nil, version: String? = nil, registryUrl: String? = nil) {
            self.name = name
            self.version = version
            self.registryUrl = registryUrl
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionSecretRequest: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var value: String?
        @Rest
        public var additional: [String: JSON]

        public init(name: String? = nil, value: String? = nil, additional: [String: JSON] = [:]) {
            self.name = name
            self.value = value
            self.additional = additional
        }
    }
}
