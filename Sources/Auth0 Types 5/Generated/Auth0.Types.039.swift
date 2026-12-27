public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_4
public import JSON

extension Auth0 {
    public enum ListFormsResponseContent: Hashable, Sendable, JSON.Coded {
        indirect case list([Auth0.FormSummary])
        indirect case listFormsOffsetPaginatedResponseContent(Auth0.ListFormsOffsetPaginatedResponseContent)
        case other(JSON)
    }
}

extension Auth0.ListFormsResponseContent {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(Auth0.FormSummary.coder).parse(json: json)) }
                if json.isObject { return .listFormsOffsetPaginatedResponseContent(try Auth0.ListFormsOffsetPaginatedResponseContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Auth0.FormSummary.coder).json(value)
                case .listFormsOffsetPaginatedResponseContent(let value): try Auth0.ListFormsOffsetPaginatedResponseContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
