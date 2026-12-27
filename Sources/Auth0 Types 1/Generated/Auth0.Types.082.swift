import Coder_Macros
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientAddonAzureSB: Hashable, Sendable, JSON.Coded {
        public var namespace: String?
        @Named("sasKeyName")
        public var sasKeyName: String?
        @Named("sasKey")
        public var sasKey: String?
        @Named("entityPath")
        public var entityPath: String?
        public var expiration: Int64?
        @Rest
        public var additional: [String: JSON]

        public init(namespace: String? = nil, sasKeyName: String? = nil, sasKey: String? = nil, entityPath: String? = nil, expiration: Int64? = nil, additional: [String: JSON] = [:]) {
            self.namespace = namespace
            self.sasKeyName = sasKeyName
            self.sasKey = sasKey
            self.entityPath = entityPath
            self.expiration = expiration
            self.additional = additional
        }
    }
}
