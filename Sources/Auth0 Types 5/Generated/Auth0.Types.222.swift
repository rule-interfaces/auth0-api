public import Auth0_Types_1
public import Auth0_Types_4
public import JSON

extension Auth0 {
    public enum EventStreamCloudEventUserDeletedObjectIdentitiesItem: Hashable, Sendable, JSON.Coded {
        indirect case eventStreamCloudEventUserDeletedObjectIdentitiesItemCustom(Auth0.EventStreamCloudEventUserDeletedObjectIdentitiesItemCustom)
        indirect case eventStreamCloudEventUserDeletedObjectIdentitiesItemDatabase(Auth0.EventStreamCloudEventUserDeletedObjectIdentitiesItemDatabase)
        indirect case eventStreamCloudEventUserDeletedObjectIdentitiesItemEnterprise(Auth0.EventStreamCloudEventUserDeletedObjectIdentitiesItemEnterprise)
        indirect case eventStreamCloudEventUserDeletedObjectIdentitiesItemPasswordless(Auth0.EventStreamCloudEventUserDeletedObjectIdentitiesItemPasswordless)
        indirect case eventStreamCloudEventUserDeletedObjectIdentitiesItemSocial(Auth0.EventStreamCloudEventUserDeletedObjectIdentitiesItemSocial)
        case other(JSON)
    }
}

extension Auth0.EventStreamCloudEventUserDeletedObjectIdentitiesItem {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["provider"] == .string("custom") && json["isSocial"] == .bool(false) {
                    return .eventStreamCloudEventUserDeletedObjectIdentitiesItemCustom(try Auth0.EventStreamCloudEventUserDeletedObjectIdentitiesItemCustom.coder.parse(json: json))
                }
                if json.isObject && json["provider"] == .string("auth0") && json["isSocial"] == .bool(false) {
                    return .eventStreamCloudEventUserDeletedObjectIdentitiesItemDatabase(try Auth0.EventStreamCloudEventUserDeletedObjectIdentitiesItemDatabase.coder.parse(json: json))
                }
                if json.isObject && json["isSocial"] == .bool(false) {
                    do throws(JSON.Error) {
                        return .eventStreamCloudEventUserDeletedObjectIdentitiesItemEnterprise(try Auth0.EventStreamCloudEventUserDeletedObjectIdentitiesItemEnterprise.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["isSocial"] == .bool(false) {
                    return .eventStreamCloudEventUserDeletedObjectIdentitiesItemPasswordless(try Auth0.EventStreamCloudEventUserDeletedObjectIdentitiesItemPasswordless.coder.parse(json: json))
                }
                if json.isObject && json["isSocial"] == .bool(true) {
                    return .eventStreamCloudEventUserDeletedObjectIdentitiesItemSocial(try Auth0.EventStreamCloudEventUserDeletedObjectIdentitiesItemSocial.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .eventStreamCloudEventUserDeletedObjectIdentitiesItemCustom(let value): try Auth0.EventStreamCloudEventUserDeletedObjectIdentitiesItemCustom.coder.json(value)
                case .eventStreamCloudEventUserDeletedObjectIdentitiesItemDatabase(let value): try Auth0.EventStreamCloudEventUserDeletedObjectIdentitiesItemDatabase.coder.json(value)
                case .eventStreamCloudEventUserDeletedObjectIdentitiesItemEnterprise(let value): try Auth0.EventStreamCloudEventUserDeletedObjectIdentitiesItemEnterprise.coder.json(value)
                case .eventStreamCloudEventUserDeletedObjectIdentitiesItemPasswordless(let value): try Auth0.EventStreamCloudEventUserDeletedObjectIdentitiesItemPasswordless.coder.json(value)
                case .eventStreamCloudEventUserDeletedObjectIdentitiesItemSocial(let value): try Auth0.EventStreamCloudEventUserDeletedObjectIdentitiesItemSocial.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
