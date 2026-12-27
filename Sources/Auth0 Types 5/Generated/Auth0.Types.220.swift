public import Auth0_Types_1
public import Auth0_Types_4
public import JSON

extension Auth0 {
    public enum EventStreamCloudEventUserCreatedObjectIdentitiesItem: Hashable, Sendable, JSON.Coded {
        indirect case eventStreamCloudEventUserCreatedObjectIdentitiesItemCustom(Auth0.EventStreamCloudEventUserCreatedObjectIdentitiesItemCustom)
        indirect case eventStreamCloudEventUserCreatedObjectIdentitiesItemDatabase(Auth0.EventStreamCloudEventUserCreatedObjectIdentitiesItemDatabase)
        indirect case eventStreamCloudEventUserCreatedObjectIdentitiesItemEnterprise(Auth0.EventStreamCloudEventUserCreatedObjectIdentitiesItemEnterprise)
        indirect case eventStreamCloudEventUserCreatedObjectIdentitiesItemPasswordless(Auth0.EventStreamCloudEventUserCreatedObjectIdentitiesItemPasswordless)
        indirect case eventStreamCloudEventUserCreatedObjectIdentitiesItemSocial(Auth0.EventStreamCloudEventUserCreatedObjectIdentitiesItemSocial)
        case other(JSON)
    }
}

extension Auth0.EventStreamCloudEventUserCreatedObjectIdentitiesItem {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["provider"] == .string("custom") && json["isSocial"] == .bool(false) {
                    return .eventStreamCloudEventUserCreatedObjectIdentitiesItemCustom(try Auth0.EventStreamCloudEventUserCreatedObjectIdentitiesItemCustom.coder.parse(json: json))
                }
                if json.isObject && json["provider"] == .string("auth0") && json["isSocial"] == .bool(false) {
                    return .eventStreamCloudEventUserCreatedObjectIdentitiesItemDatabase(try Auth0.EventStreamCloudEventUserCreatedObjectIdentitiesItemDatabase.coder.parse(json: json))
                }
                if json.isObject && json["isSocial"] == .bool(false) {
                    do throws(JSON.Error) {
                        return .eventStreamCloudEventUserCreatedObjectIdentitiesItemEnterprise(try Auth0.EventStreamCloudEventUserCreatedObjectIdentitiesItemEnterprise.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["isSocial"] == .bool(false) {
                    return .eventStreamCloudEventUserCreatedObjectIdentitiesItemPasswordless(try Auth0.EventStreamCloudEventUserCreatedObjectIdentitiesItemPasswordless.coder.parse(json: json))
                }
                if json.isObject && json["isSocial"] == .bool(true) {
                    return .eventStreamCloudEventUserCreatedObjectIdentitiesItemSocial(try Auth0.EventStreamCloudEventUserCreatedObjectIdentitiesItemSocial.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .eventStreamCloudEventUserCreatedObjectIdentitiesItemCustom(let value): try Auth0.EventStreamCloudEventUserCreatedObjectIdentitiesItemCustom.coder.json(value)
                case .eventStreamCloudEventUserCreatedObjectIdentitiesItemDatabase(let value): try Auth0.EventStreamCloudEventUserCreatedObjectIdentitiesItemDatabase.coder.json(value)
                case .eventStreamCloudEventUserCreatedObjectIdentitiesItemEnterprise(let value): try Auth0.EventStreamCloudEventUserCreatedObjectIdentitiesItemEnterprise.coder.json(value)
                case .eventStreamCloudEventUserCreatedObjectIdentitiesItemPasswordless(let value): try Auth0.EventStreamCloudEventUserCreatedObjectIdentitiesItemPasswordless.coder.json(value)
                case .eventStreamCloudEventUserCreatedObjectIdentitiesItemSocial(let value): try Auth0.EventStreamCloudEventUserCreatedObjectIdentitiesItemSocial.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
