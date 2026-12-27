public import Auth0_Types_1
public import Auth0_Types_3
public import Auth0_Types_5
public import JSON

extension Auth0 {
    public enum EventStreamCloudEventConnectionCreatedObject: Hashable, Sendable, JSON.Coded {
        indirect case eventStreamCloudEventConnectionCreatedObject0(Auth0.EventStreamCloudEventConnectionCreatedObject0)
        indirect case eventStreamCloudEventConnectionCreatedObject1(Auth0.EventStreamCloudEventConnectionCreatedObject1)
        indirect case eventStreamCloudEventConnectionCreatedObject2(Auth0.EventStreamCloudEventConnectionCreatedObject2)
        indirect case eventStreamCloudEventConnectionCreatedObject3(Auth0.EventStreamCloudEventConnectionCreatedObject3)
        indirect case eventStreamCloudEventConnectionCreatedObject4(Auth0.EventStreamCloudEventConnectionCreatedObject4)
        indirect case eventStreamCloudEventConnectionCreatedObject5(Auth0.EventStreamCloudEventConnectionCreatedObject5)
        indirect case eventStreamCloudEventConnectionCreatedObject6(Auth0.EventStreamCloudEventConnectionCreatedObject6)
        indirect case eventStreamCloudEventConnectionCreatedObject7(Auth0.EventStreamCloudEventConnectionCreatedObject7)
        case other(JSON)
    }
}

extension Auth0.EventStreamCloudEventConnectionCreatedObject {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["strategy"] == .string("oidc") {
                    return .eventStreamCloudEventConnectionCreatedObject0(try Auth0.EventStreamCloudEventConnectionCreatedObject0.coder.parse(json: json))
                }
                if json.isObject && json["strategy"] == .string("okta") {
                    return .eventStreamCloudEventConnectionCreatedObject1(try Auth0.EventStreamCloudEventConnectionCreatedObject1.coder.parse(json: json))
                }
                if json.isObject && json["strategy"] == .string("samlp") {
                    return .eventStreamCloudEventConnectionCreatedObject2(try Auth0.EventStreamCloudEventConnectionCreatedObject2.coder.parse(json: json))
                }
                if json.isObject && json["strategy"] == .string("pingfederate") {
                    return .eventStreamCloudEventConnectionCreatedObject3(try Auth0.EventStreamCloudEventConnectionCreatedObject3.coder.parse(json: json))
                }
                if json.isObject && json["strategy"] == .string("adfs") {
                    return .eventStreamCloudEventConnectionCreatedObject4(try Auth0.EventStreamCloudEventConnectionCreatedObject4.coder.parse(json: json))
                }
                if json.isObject && json["strategy"] == .string("ad") {
                    return .eventStreamCloudEventConnectionCreatedObject5(try Auth0.EventStreamCloudEventConnectionCreatedObject5.coder.parse(json: json))
                }
                if json.isObject && json["strategy"] == .string("google-apps") {
                    return .eventStreamCloudEventConnectionCreatedObject6(try Auth0.EventStreamCloudEventConnectionCreatedObject6.coder.parse(json: json))
                }
                if json.isObject && json["strategy"] == .string("waad") {
                    return .eventStreamCloudEventConnectionCreatedObject7(try Auth0.EventStreamCloudEventConnectionCreatedObject7.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .eventStreamCloudEventConnectionCreatedObject0(let value): try Auth0.EventStreamCloudEventConnectionCreatedObject0.coder.json(value)
                case .eventStreamCloudEventConnectionCreatedObject1(let value): try Auth0.EventStreamCloudEventConnectionCreatedObject1.coder.json(value)
                case .eventStreamCloudEventConnectionCreatedObject2(let value): try Auth0.EventStreamCloudEventConnectionCreatedObject2.coder.json(value)
                case .eventStreamCloudEventConnectionCreatedObject3(let value): try Auth0.EventStreamCloudEventConnectionCreatedObject3.coder.json(value)
                case .eventStreamCloudEventConnectionCreatedObject4(let value): try Auth0.EventStreamCloudEventConnectionCreatedObject4.coder.json(value)
                case .eventStreamCloudEventConnectionCreatedObject5(let value): try Auth0.EventStreamCloudEventConnectionCreatedObject5.coder.json(value)
                case .eventStreamCloudEventConnectionCreatedObject6(let value): try Auth0.EventStreamCloudEventConnectionCreatedObject6.coder.json(value)
                case .eventStreamCloudEventConnectionCreatedObject7(let value): try Auth0.EventStreamCloudEventConnectionCreatedObject7.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
