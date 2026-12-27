public import Auth0_Types_1
public import Auth0_Types_4
public import JSON

extension Auth0 {
    public enum EventStreamCloudEventUserUpdatedObjectIdentitiesItem: Hashable, Sendable, JSON.Coded {
        indirect case eventStreamCloudEventUserUpdatedObjectIdentitiesItemCustom(Auth0.EventStreamCloudEventUserUpdatedObjectIdentitiesItemCustom)
        indirect case eventStreamCloudEventUserUpdatedObjectIdentitiesItemDatabase(Auth0.EventStreamCloudEventUserUpdatedObjectIdentitiesItemDatabase)
        indirect case eventStreamCloudEventUserUpdatedObjectIdentitiesItemEnterprise(Auth0.EventStreamCloudEventUserUpdatedObjectIdentitiesItemEnterprise)
        indirect case eventStreamCloudEventUserUpdatedObjectIdentitiesItemPasswordless(Auth0.EventStreamCloudEventUserUpdatedObjectIdentitiesItemPasswordless)
        indirect case eventStreamCloudEventUserUpdatedObjectIdentitiesItemSocial(Auth0.EventStreamCloudEventUserUpdatedObjectIdentitiesItemSocial)
        case other(JSON)
    }
}

extension Auth0.EventStreamCloudEventUserUpdatedObjectIdentitiesItem {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["provider"] == .string("custom") && json["isSocial"] == .bool(false) {
                    return .eventStreamCloudEventUserUpdatedObjectIdentitiesItemCustom(try Auth0.EventStreamCloudEventUserUpdatedObjectIdentitiesItemCustom.coder.parse(json: json))
                }
                if json.isObject && json["provider"] == .string("auth0") && json["isSocial"] == .bool(false) {
                    return .eventStreamCloudEventUserUpdatedObjectIdentitiesItemDatabase(try Auth0.EventStreamCloudEventUserUpdatedObjectIdentitiesItemDatabase.coder.parse(json: json))
                }
                if json.isObject && json["isSocial"] == .bool(false) {
                    do throws(JSON.Error) {
                        return .eventStreamCloudEventUserUpdatedObjectIdentitiesItemEnterprise(try Auth0.EventStreamCloudEventUserUpdatedObjectIdentitiesItemEnterprise.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["isSocial"] == .bool(false) {
                    return .eventStreamCloudEventUserUpdatedObjectIdentitiesItemPasswordless(try Auth0.EventStreamCloudEventUserUpdatedObjectIdentitiesItemPasswordless.coder.parse(json: json))
                }
                if json.isObject && json["isSocial"] == .bool(true) {
                    return .eventStreamCloudEventUserUpdatedObjectIdentitiesItemSocial(try Auth0.EventStreamCloudEventUserUpdatedObjectIdentitiesItemSocial.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .eventStreamCloudEventUserUpdatedObjectIdentitiesItemCustom(let value): try Auth0.EventStreamCloudEventUserUpdatedObjectIdentitiesItemCustom.coder.json(value)
                case .eventStreamCloudEventUserUpdatedObjectIdentitiesItemDatabase(let value): try Auth0.EventStreamCloudEventUserUpdatedObjectIdentitiesItemDatabase.coder.json(value)
                case .eventStreamCloudEventUserUpdatedObjectIdentitiesItemEnterprise(let value): try Auth0.EventStreamCloudEventUserUpdatedObjectIdentitiesItemEnterprise.coder.json(value)
                case .eventStreamCloudEventUserUpdatedObjectIdentitiesItemPasswordless(let value): try Auth0.EventStreamCloudEventUserUpdatedObjectIdentitiesItemPasswordless.coder.json(value)
                case .eventStreamCloudEventUserUpdatedObjectIdentitiesItemSocial(let value): try Auth0.EventStreamCloudEventUserUpdatedObjectIdentitiesItemSocial.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
