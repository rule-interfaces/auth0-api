public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CspReportToEndpoint: Hashable, Sendable, JSON.Coded {
        public var url: String?

        public init(url: String? = nil) {
            self.url = url
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventContextClient: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var metadata: JSON

        public init(id: String, name: String, metadata: JSON) {
            self.id = id
            self.name = name
            self.metadata = metadata
        }
    }
}
