public import Auth0_Types_1
public import Auth0_Types_4
public import JSON

extension Auth0 {
    public enum EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItem: Hashable, Sendable, JSON.Coded {
        indirect case eventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemCustom(Auth0.EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemCustom)
        indirect case eventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemDatabase(Auth0.EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemDatabase)
        indirect case eventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemEnterprise(Auth0.EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemEnterprise)
        indirect case eventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemPasswordless(Auth0.EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemPasswordless)
        indirect case eventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemSocial(Auth0.EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemSocial)
        case other(JSON)
    }
}

extension Auth0.EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItem {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["provider"] == .string("custom") && json["isSocial"] == .bool(false) {
                    return .eventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemCustom(try Auth0.EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemCustom.coder.parse(json: json))
                }
                if json.isObject && json["provider"] == .string("auth0") && json["isSocial"] == .bool(false) {
                    return .eventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemDatabase(try Auth0.EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemDatabase.coder.parse(json: json))
                }
                if json.isObject && json["isSocial"] == .bool(false) {
                    do throws(JSON.Error) {
                        return .eventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemEnterprise(
                            try Auth0.EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemEnterprise.coder.parse(json: json)
                        )
                    } catch {}
                }
                if json.isObject && json["isSocial"] == .bool(false) {
                    return .eventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemPasswordless(
                        try Auth0.EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemPasswordless.coder.parse(json: json)
                    )
                }
                if json.isObject && json["isSocial"] == .bool(true) {
                    return .eventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemSocial(try Auth0.EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemSocial.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .eventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemCustom(let value): try Auth0.EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemCustom.coder.json(value)
                case .eventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemDatabase(let value): try Auth0.EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemDatabase.coder.json(value)

                case .eventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemEnterprise(let value):
                    try Auth0.EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemEnterprise.coder.json(value)

                case .eventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemPasswordless(let value):
                    try Auth0.EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemPasswordless.coder.json(value)

                case .eventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemSocial(let value): try Auth0.EventStreamCloudEventUserDeletedPreviousObjectIdentitiesItemSocial.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
