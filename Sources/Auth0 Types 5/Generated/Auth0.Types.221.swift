public import Auth0_Types_1
public import Auth0_Types_4
public import JSON

extension Auth0 {
    public enum EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItem: Hashable, Sendable, JSON.Coded {
        indirect case eventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemCustom(Auth0.EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemCustom)
        indirect case eventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemDatabase(Auth0.EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemDatabase)
        indirect case eventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemEnterprise(Auth0.EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemEnterprise)
        indirect case eventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemPasswordless(Auth0.EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemPasswordless)
        indirect case eventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemSocial(Auth0.EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemSocial)
        case other(JSON)
    }
}

extension Auth0.EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItem {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["provider"] == .string("custom") && json["isSocial"] == .bool(false) {
                    return .eventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemCustom(try Auth0.EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemCustom.coder.parse(json: json))
                }
                if json.isObject && json["provider"] == .string("auth0") && json["isSocial"] == .bool(false) {
                    return .eventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemDatabase(try Auth0.EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemDatabase.coder.parse(json: json))
                }
                if json.isObject && json["isSocial"] == .bool(false) {
                    do throws(JSON.Error) {
                        return .eventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemEnterprise(
                            try Auth0.EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemEnterprise.coder.parse(json: json)
                        )
                    } catch {}
                }
                if json.isObject && json["isSocial"] == .bool(false) {
                    return .eventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemPasswordless(
                        try Auth0.EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemPasswordless.coder.parse(json: json)
                    )
                }
                if json.isObject && json["isSocial"] == .bool(true) {
                    return .eventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemSocial(try Auth0.EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemSocial.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .eventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemCustom(let value): try Auth0.EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemCustom.coder.json(value)
                case .eventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemDatabase(let value): try Auth0.EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemDatabase.coder.json(value)

                case .eventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemEnterprise(let value):
                    try Auth0.EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemEnterprise.coder.json(value)

                case .eventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemPasswordless(let value):
                    try Auth0.EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemPasswordless.coder.json(value)

                case .eventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemSocial(let value): try Auth0.EventStreamCloudEventUserCreatedPreviousObjectIdentitiesItemSocial.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
