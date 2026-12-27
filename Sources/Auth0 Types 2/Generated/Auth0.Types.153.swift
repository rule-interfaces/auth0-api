public import Auth0_Types_1
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupMember: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var memberType: Auth0.GroupMember.MemberType?
        public var type: Auth0.GroupMember.TypeValue?
        public var connectionId: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Rest
        public var additional: [String: JSON]

        public init(
            id: String? = nil,
            memberType: Auth0.GroupMember.MemberType? = nil,
            type: Auth0.GroupMember.TypeValue? = nil,
            connectionId: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.id = id
            self.memberType = memberType
            self.type = type
            self.connectionId = connectionId
            self.createdAt = createdAt
            self.additional = additional
        }
    }
}

extension Auth0.GroupMember.MemberType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "group": .group
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .group: "group"
        case .other(let value): value
        }
    }
}

extension Auth0.GroupMember.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "connection": .connection
            case "organization": .organization
            case "tenant": .tenant
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .connection: "connection"
        case .organization: "organization"
        case .tenant: "tenant"
        case .other(let value): value
        }
    }
}

extension Auth0.GroupMember {
    public enum MemberType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case group
        case other(String)
    }
}

extension Auth0.GroupMember {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case connection
        case organization
        case tenant
        case other(String)
    }
}
