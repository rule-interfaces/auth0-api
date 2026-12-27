public import Auth0_Types_1
public import JSON

extension Auth0 {
    public enum AculOrganizationFilter: Hashable, Sendable, JSON.Coded {
        indirect case aculOrganizationFilterById(Auth0.AculOrganizationFilterById)
        indirect case aculOrganizationFilterByMetadata(Auth0.AculOrganizationFilterByMetadata)
        case other(JSON)
    }
}

extension Auth0.AculOrganizationFilter {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Auth0.has(json, ["id"]) { return .aculOrganizationFilterById(try Auth0.AculOrganizationFilterById.coder.parse(json: json)) }
                if json.isObject && Auth0.has(json, ["metadata"]) { return .aculOrganizationFilterByMetadata(try Auth0.AculOrganizationFilterByMetadata.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .aculOrganizationFilterById(let value): try Auth0.AculOrganizationFilterById.coder.json(value)
                case .aculOrganizationFilterByMetadata(let value): try Auth0.AculOrganizationFilterByMetadata.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
