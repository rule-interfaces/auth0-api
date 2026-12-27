public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_4
public import JSON

extension Auth0 {
    public enum ListRoleUsersResponseContent: Hashable, Sendable, JSON.Coded {
        indirect case list([Auth0.RoleUser])
        indirect case listRoleUsersOffsetPaginatedResponseContent(Auth0.ListRoleUsersOffsetPaginatedResponseContent)
        indirect case listRoleUsersPaginatedResponseContent(Auth0.ListRoleUsersPaginatedResponseContent)
        case other(JSON)
    }
}

extension Auth0.ListRoleUsersResponseContent {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(Auth0.RoleUser.coder).parse(json: json)) }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .listRoleUsersOffsetPaginatedResponseContent(try Auth0.ListRoleUsersOffsetPaginatedResponseContent.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .listRoleUsersPaginatedResponseContent(try Auth0.ListRoleUsersPaginatedResponseContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Auth0.RoleUser.coder).json(value)
                case .listRoleUsersOffsetPaginatedResponseContent(let value): try Auth0.ListRoleUsersOffsetPaginatedResponseContent.coder.json(value)
                case .listRoleUsersPaginatedResponseContent(let value): try Auth0.ListRoleUsersPaginatedResponseContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
