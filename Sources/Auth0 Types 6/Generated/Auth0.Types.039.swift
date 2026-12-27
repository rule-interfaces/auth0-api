public import Auth0_Types_1
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateSegmentResponseContent: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var type: Auth0.UpdateSegmentResponseContent.TypeValue
        public var status: Auth0.UpdateSegmentResponseContent.Status
        public var rules: [Auth0.SegmentRule]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?

        public init(
            id: String,
            name: String,
            type: Auth0.UpdateSegmentResponseContent.TypeValue,
            status: Auth0.UpdateSegmentResponseContent.Status,
            rules: [Auth0.SegmentRule],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil
        ) {
            self.id = id
            self.name = name
            self.type = type
            self.status = status
            self.rules = rules
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
        }
    }
}

extension Auth0.UpdateSegmentResponseContent.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "self": .`self`
            case "auth0": .auth0
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`self`: "self"
        case .auth0: "auth0"
        case .other(let value): value
        }
    }
}

extension Auth0.UpdateSegmentResponseContent.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "archived": .archived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .archived: "archived"
        case .other(let value): value
        }
    }
}

extension Auth0.UpdateSegmentResponseContent {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `self`
        case auth0
        case other(String)
    }
}

extension Auth0.UpdateSegmentResponseContent {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case archived
        case other(String)
    }
}
