public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateExportUsersResponseContent: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var type: String
        public var id: String
        public var createdAt: String?
        public var connectionId: String?
        public var format: Auth0.CreateExportUsersResponseContent.Format?
        public var limit: Int64?
        public var fields: [Auth0.CreateExportUsersFields]?
        @Rest
        public var additional: [String: JSON]

        public init(
            status: String,
            type: String,
            id: String,
            createdAt: String? = nil,
            connectionId: String? = nil,
            format: Auth0.CreateExportUsersResponseContent.Format? = nil,
            limit: Int64? = nil,
            fields: [Auth0.CreateExportUsersFields]? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.status = status
            self.type = type
            self.id = id
            self.createdAt = createdAt
            self.connectionId = connectionId
            self.format = format
            self.limit = limit
            self.fields = fields
            self.additional = additional
        }
    }
}

extension Auth0.CreateExportUsersResponseContent.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "csv": .csv
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .csv: "csv"
        case .other(let value): value
        }
    }
}

extension Auth0.CreateExportUsersResponseContent {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case csv
        case other(String)
    }
}
