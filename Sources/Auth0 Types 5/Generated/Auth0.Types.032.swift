public import Auth0_Types_1
public import Auth0_Types_4
public import JSON

extension Auth0 {
    public enum ListDeviceCredentialsResponseContent: Hashable, Sendable, JSON.Coded {
        indirect case list([Auth0.DeviceCredential])
        indirect case listDeviceCredentialsOffsetPaginatedResponseContent(Auth0.ListDeviceCredentialsOffsetPaginatedResponseContent)
        case other(JSON)
    }
}

extension Auth0.ListDeviceCredentialsResponseContent {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(Auth0.DeviceCredential.coder).parse(json: json)) }
                if json.isObject { return .listDeviceCredentialsOffsetPaginatedResponseContent(try Auth0.ListDeviceCredentialsOffsetPaginatedResponseContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Auth0.DeviceCredential.coder).json(value)
                case .listDeviceCredentialsOffsetPaginatedResponseContent(let value): try Auth0.ListDeviceCredentialsOffsetPaginatedResponseContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
