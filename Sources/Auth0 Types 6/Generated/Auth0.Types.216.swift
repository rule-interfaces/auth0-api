public import Auth0_Types_1
public import Auth0_Types_3
public import Auth0_Types_5
public import JSON

extension Auth0 {
    public enum EventStreamCloudEventConnectionDeletedObject: Hashable, Sendable, JSON.Coded {
        indirect case eventStreamCloudEventConnectionDeletedObject0(Auth0.EventStreamCloudEventConnectionDeletedObject0)
        indirect case eventStreamCloudEventConnectionDeletedObject1(Auth0.EventStreamCloudEventConnectionDeletedObject1)
        indirect case eventStreamCloudEventConnectionDeletedObject2(Auth0.EventStreamCloudEventConnectionDeletedObject2)
        indirect case eventStreamCloudEventConnectionDeletedObject3(Auth0.EventStreamCloudEventConnectionDeletedObject3)
        indirect case eventStreamCloudEventConnectionDeletedObject4(Auth0.EventStreamCloudEventConnectionDeletedObject4)
        indirect case eventStreamCloudEventConnectionDeletedObject5(Auth0.EventStreamCloudEventConnectionDeletedObject5)
        indirect case eventStreamCloudEventConnectionDeletedObject6(Auth0.EventStreamCloudEventConnectionDeletedObject6)
        indirect case eventStreamCloudEventConnectionDeletedObject7(Auth0.EventStreamCloudEventConnectionDeletedObject7)
        case other(JSON)
    }
}

extension Auth0.EventStreamCloudEventConnectionDeletedObject {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["strategy"] == .string("oidc") {
                    return .eventStreamCloudEventConnectionDeletedObject0(try Auth0.EventStreamCloudEventConnectionDeletedObject0.coder.parse(json: json))
                }
                if json.isObject && json["strategy"] == .string("okta") {
                    return .eventStreamCloudEventConnectionDeletedObject1(try Auth0.EventStreamCloudEventConnectionDeletedObject1.coder.parse(json: json))
                }
                if json.isObject && json["strategy"] == .string("samlp") {
                    return .eventStreamCloudEventConnectionDeletedObject2(try Auth0.EventStreamCloudEventConnectionDeletedObject2.coder.parse(json: json))
                }
                if json.isObject && json["strategy"] == .string("pingfederate") {
                    return .eventStreamCloudEventConnectionDeletedObject3(try Auth0.EventStreamCloudEventConnectionDeletedObject3.coder.parse(json: json))
                }
                if json.isObject && json["strategy"] == .string("adfs") {
                    return .eventStreamCloudEventConnectionDeletedObject4(try Auth0.EventStreamCloudEventConnectionDeletedObject4.coder.parse(json: json))
                }
                if json.isObject && json["strategy"] == .string("ad") {
                    return .eventStreamCloudEventConnectionDeletedObject5(try Auth0.EventStreamCloudEventConnectionDeletedObject5.coder.parse(json: json))
                }
                if json.isObject && json["strategy"] == .string("google-apps") {
                    return .eventStreamCloudEventConnectionDeletedObject6(try Auth0.EventStreamCloudEventConnectionDeletedObject6.coder.parse(json: json))
                }
                if json.isObject && json["strategy"] == .string("waad") {
                    return .eventStreamCloudEventConnectionDeletedObject7(try Auth0.EventStreamCloudEventConnectionDeletedObject7.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .eventStreamCloudEventConnectionDeletedObject0(let value): try Auth0.EventStreamCloudEventConnectionDeletedObject0.coder.json(value)
                case .eventStreamCloudEventConnectionDeletedObject1(let value): try Auth0.EventStreamCloudEventConnectionDeletedObject1.coder.json(value)
                case .eventStreamCloudEventConnectionDeletedObject2(let value): try Auth0.EventStreamCloudEventConnectionDeletedObject2.coder.json(value)
                case .eventStreamCloudEventConnectionDeletedObject3(let value): try Auth0.EventStreamCloudEventConnectionDeletedObject3.coder.json(value)
                case .eventStreamCloudEventConnectionDeletedObject4(let value): try Auth0.EventStreamCloudEventConnectionDeletedObject4.coder.json(value)
                case .eventStreamCloudEventConnectionDeletedObject5(let value): try Auth0.EventStreamCloudEventConnectionDeletedObject5.coder.json(value)
                case .eventStreamCloudEventConnectionDeletedObject6(let value): try Auth0.EventStreamCloudEventConnectionDeletedObject6.coder.json(value)
                case .eventStreamCloudEventConnectionDeletedObject7(let value): try Auth0.EventStreamCloudEventConnectionDeletedObject7.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
