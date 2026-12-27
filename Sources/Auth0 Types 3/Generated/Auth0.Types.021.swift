public import Auth0_Types_1
public import Auth0_Types_2
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFeatureFlagResponseContent: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var type: Auth0.CreateFeatureFlagResponseContent.TypeValue
        public var status: Auth0.CreateFeatureFlagResponseContent.Status
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?
        public var parameters: [String: Auth0.FeatureFlagConfigParam]?

        public init(
            id: String,
            name: String,
            type: Auth0.CreateFeatureFlagResponseContent.TypeValue,
            status: Auth0.CreateFeatureFlagResponseContent.Status,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil,
            parameters: [String: Auth0.FeatureFlagConfigParam]? = nil
        ) {
            self.id = id
            self.name = name
            self.type = type
            self.status = status
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.parameters = parameters
        }
    }
}

extension Auth0.CreateFeatureFlagResponseContent.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auth0": .auth0
            case "self": .`self`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auth0: "auth0"
        case .`self`: "self"
        case .other(let value): value
        }
    }
}

extension Auth0.CreateFeatureFlagResponseContent.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "active": .active
            case "archived": .archived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .active: "active"
        case .archived: "archived"
        case .other(let value): value
        }
    }
}

extension Auth0.CreateFeatureFlagResponseContent {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auth0
        case `self`
        case other(String)
    }
}

extension Auth0.CreateFeatureFlagResponseContent {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case active
        case archived
        case other(String)
    }
}
