public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateExportUsersFields: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var exportAs: String?

        public init(name: String, exportAs: String? = nil) {
            self.name = name
            self.exportAs = exportAs
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateImportUsersResponseContent: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var type: String
        public var createdAt: String
        public var id: String
        public var connectionId: String
        public var externalId: String?
        @Rest
        public var additional: [String: JSON]

        public init(status: String, type: String, createdAt: String, id: String, connectionId: String, externalId: String? = nil, additional: [String: JSON] = [:]) {
            self.status = status
            self.type = type
            self.createdAt = createdAt
            self.id = id
            self.connectionId = connectionId
            self.externalId = externalId
            self.additional = additional
        }
    }
}
