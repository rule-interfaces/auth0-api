public import Auth0_Types_1
public import Auth0_Types_4
public import JSON

extension Auth0 {
    public enum EventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItem: Hashable, Sendable, JSON.Coded {
        indirect case eventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemCustom(Auth0.EventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemCustom)
        indirect case eventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemDatabase(Auth0.EventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemDatabase)
        indirect case eventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemEnterprise(Auth0.EventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemEnterprise)
        indirect case eventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemPasswordless(Auth0.EventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemPasswordless)
        indirect case eventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemSocial(Auth0.EventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemSocial)
        case other(JSON)
    }
}

extension Auth0.EventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItem {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["provider"] == .string("custom") && json["isSocial"] == .bool(false) {
                    return .eventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemCustom(try Auth0.EventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemCustom.coder.parse(json: json))
                }
                if json.isObject && json["provider"] == .string("auth0") && json["isSocial"] == .bool(false) {
                    return .eventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemDatabase(try Auth0.EventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemDatabase.coder.parse(json: json))
                }
                if json.isObject && json["isSocial"] == .bool(false) {
                    do throws(JSON.Error) {
                        return .eventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemEnterprise(
                            try Auth0.EventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemEnterprise.coder.parse(json: json)
                        )
                    } catch {}
                }
                if json.isObject && json["isSocial"] == .bool(false) {
                    return .eventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemPasswordless(
                        try Auth0.EventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemPasswordless.coder.parse(json: json)
                    )
                }
                if json.isObject && json["isSocial"] == .bool(true) {
                    return .eventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemSocial(try Auth0.EventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemSocial.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .eventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemCustom(let value): try Auth0.EventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemCustom.coder.json(value)
                case .eventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemDatabase(let value): try Auth0.EventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemDatabase.coder.json(value)

                case .eventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemEnterprise(let value):
                    try Auth0.EventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemEnterprise.coder.json(value)

                case .eventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemPasswordless(let value):
                    try Auth0.EventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemPasswordless.coder.json(value)

                case .eventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemSocial(let value): try Auth0.EventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemSocial.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
