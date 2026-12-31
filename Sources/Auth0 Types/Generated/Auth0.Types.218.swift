public import Auth0_Types_1
public import Auth0_Types_3
public import Auth0_Types_5
public import JSON

extension Auth0 {
    public enum EventStreamCloudEventConnectionUpdatedObject: Hashable, Sendable, JSON.Coded {
        indirect case eventStreamCloudEventConnectionUpdatedObject0(Auth0.EventStreamCloudEventConnectionUpdatedObject0)
        indirect case eventStreamCloudEventConnectionUpdatedObject1(Auth0.EventStreamCloudEventConnectionUpdatedObject1)
        indirect case eventStreamCloudEventConnectionUpdatedObject2(Auth0.EventStreamCloudEventConnectionUpdatedObject2)
        indirect case eventStreamCloudEventConnectionUpdatedObject3(Auth0.EventStreamCloudEventConnectionUpdatedObject3)
        indirect case eventStreamCloudEventConnectionUpdatedObject4(Auth0.EventStreamCloudEventConnectionUpdatedObject4)
        indirect case eventStreamCloudEventConnectionUpdatedObject5(Auth0.EventStreamCloudEventConnectionUpdatedObject5)
        indirect case eventStreamCloudEventConnectionUpdatedObject6(Auth0.EventStreamCloudEventConnectionUpdatedObject6)
        indirect case eventStreamCloudEventConnectionUpdatedObject7(Auth0.EventStreamCloudEventConnectionUpdatedObject7)
        case other(JSON)
    }
}

extension Auth0.EventStreamCloudEventConnectionUpdatedObject {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["strategy"] == .string("oidc") {
                    return .eventStreamCloudEventConnectionUpdatedObject0(try Auth0.EventStreamCloudEventConnectionUpdatedObject0.coder.parse(json: json))
                }
                if json.isObject && json["strategy"] == .string("okta") {
                    return .eventStreamCloudEventConnectionUpdatedObject1(try Auth0.EventStreamCloudEventConnectionUpdatedObject1.coder.parse(json: json))
                }
                if json.isObject && json["strategy"] == .string("samlp") {
                    return .eventStreamCloudEventConnectionUpdatedObject2(try Auth0.EventStreamCloudEventConnectionUpdatedObject2.coder.parse(json: json))
                }
                if json.isObject && json["strategy"] == .string("pingfederate") {
                    return .eventStreamCloudEventConnectionUpdatedObject3(try Auth0.EventStreamCloudEventConnectionUpdatedObject3.coder.parse(json: json))
                }
                if json.isObject && json["strategy"] == .string("adfs") {
                    return .eventStreamCloudEventConnectionUpdatedObject4(try Auth0.EventStreamCloudEventConnectionUpdatedObject4.coder.parse(json: json))
                }
                if json.isObject && json["strategy"] == .string("ad") {
                    return .eventStreamCloudEventConnectionUpdatedObject5(try Auth0.EventStreamCloudEventConnectionUpdatedObject5.coder.parse(json: json))
                }
                if json.isObject && json["strategy"] == .string("google-apps") {
                    return .eventStreamCloudEventConnectionUpdatedObject6(try Auth0.EventStreamCloudEventConnectionUpdatedObject6.coder.parse(json: json))
                }
                if json.isObject && json["strategy"] == .string("waad") {
                    return .eventStreamCloudEventConnectionUpdatedObject7(try Auth0.EventStreamCloudEventConnectionUpdatedObject7.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .eventStreamCloudEventConnectionUpdatedObject0(let value): try Auth0.EventStreamCloudEventConnectionUpdatedObject0.coder.json(value)
                case .eventStreamCloudEventConnectionUpdatedObject1(let value): try Auth0.EventStreamCloudEventConnectionUpdatedObject1.coder.json(value)
                case .eventStreamCloudEventConnectionUpdatedObject2(let value): try Auth0.EventStreamCloudEventConnectionUpdatedObject2.coder.json(value)
                case .eventStreamCloudEventConnectionUpdatedObject3(let value): try Auth0.EventStreamCloudEventConnectionUpdatedObject3.coder.json(value)
                case .eventStreamCloudEventConnectionUpdatedObject4(let value): try Auth0.EventStreamCloudEventConnectionUpdatedObject4.coder.json(value)
                case .eventStreamCloudEventConnectionUpdatedObject5(let value): try Auth0.EventStreamCloudEventConnectionUpdatedObject5.coder.json(value)
                case .eventStreamCloudEventConnectionUpdatedObject6(let value): try Auth0.EventStreamCloudEventConnectionUpdatedObject6.coder.json(value)
                case .eventStreamCloudEventConnectionUpdatedObject7(let value): try Auth0.EventStreamCloudEventConnectionUpdatedObject7.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
