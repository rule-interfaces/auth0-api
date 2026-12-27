public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetJobResponseContent: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var type: String
        public var id: String
        public var createdAt: String?
        public var connectionId: String?
        public var location: String?
        public var percentageDone: Int64?
        public var timeLeftSeconds: Int64?
        public var format: Auth0.GetJobResponseContent.Format?
        public var statusDetails: String?
        public var summary: Auth0.GetJobSummary?
        @Rest
        public var additional: [String: JSON]

        public init(
            status: String,
            type: String,
            id: String,
            createdAt: String? = nil,
            connectionId: String? = nil,
            location: String? = nil,
            percentageDone: Int64? = nil,
            timeLeftSeconds: Int64? = nil,
            format: Auth0.GetJobResponseContent.Format? = nil,
            statusDetails: String? = nil,
            summary: Auth0.GetJobSummary? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.status = status
            self.type = type
            self.id = id
            self.createdAt = createdAt
            self.connectionId = connectionId
            self.location = location
            self.percentageDone = percentageDone
            self.timeLeftSeconds = timeLeftSeconds
            self.format = format
            self.statusDetails = statusDetails
            self.summary = summary
            self.additional = additional
        }
    }
}

extension Auth0.GetJobResponseContent.Format {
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

extension Auth0.GetJobResponseContent {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case csv
        case other(String)
    }
}
