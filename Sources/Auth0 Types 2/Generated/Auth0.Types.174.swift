public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationMemberEffectiveRole: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var description: String
        public var sources: [Auth0.OrganizationMemberEffectiveRole.Sources]

        public init(id: String, name: String, description: String, sources: [Auth0.OrganizationMemberEffectiveRole.Sources]) {
            self.id = id
            self.name = name
            self.description = description
            self.sources = sources
        }
    }
}

extension Auth0.OrganizationMemberEffectiveRole.Sources {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "direct": .direct
            case "groups": .groups
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .direct: "direct"
        case .groups: "groups"
        case .other(let value): value
        }
    }
}

extension Auth0.OrganizationMemberEffectiveRole {
    public enum Sources: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case direct
        case groups
        case other(String)
    }
}
