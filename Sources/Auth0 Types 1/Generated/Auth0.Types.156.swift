public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AculOrganizationFilterByMetadata: Hashable, Sendable, JSON.Coded {
        public var metadata: JSON

        public init(metadata: JSON) {
            self.metadata = metadata
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AculDomainFilterById: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AculDomainFilterByMetadata: Hashable, Sendable, JSON.Coded {
        public var metadata: JSON

        public init(metadata: JSON) {
            self.metadata = metadata
        }
    }
}
