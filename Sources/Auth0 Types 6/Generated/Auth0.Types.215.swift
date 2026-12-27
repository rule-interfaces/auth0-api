public import Auth0_Types_1
public import Auth0_Types_3
public import Auth0_Types_5
public import JSON

extension Auth0 {
    public enum EventStreamCloudEventConnectionCreatedPreviousObject: Hashable, Sendable, JSON.Coded {
        indirect case eventStreamCloudEventConnectionCreatedPreviousObject0(Auth0.EventStreamCloudEventConnectionCreatedPreviousObject0)
        indirect case eventStreamCloudEventConnectionCreatedPreviousObject1(Auth0.EventStreamCloudEventConnectionCreatedPreviousObject1)
        indirect case eventStreamCloudEventConnectionCreatedPreviousObject2(Auth0.EventStreamCloudEventConnectionCreatedPreviousObject2)
        indirect case eventStreamCloudEventConnectionCreatedPreviousObject3(Auth0.EventStreamCloudEventConnectionCreatedPreviousObject3)
        indirect case eventStreamCloudEventConnectionCreatedPreviousObject4(Auth0.EventStreamCloudEventConnectionCreatedPreviousObject4)
        indirect case eventStreamCloudEventConnectionCreatedPreviousObject5(Auth0.EventStreamCloudEventConnectionCreatedPreviousObject5)
        indirect case eventStreamCloudEventConnectionCreatedPreviousObject6(Auth0.EventStreamCloudEventConnectionCreatedPreviousObject6)
        indirect case eventStreamCloudEventConnectionCreatedPreviousObject7(Auth0.EventStreamCloudEventConnectionCreatedPreviousObject7)
        case other(JSON)
    }
}

extension Auth0.EventStreamCloudEventConnectionCreatedPreviousObject {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["strategy"] == .string("oidc") {
                    return .eventStreamCloudEventConnectionCreatedPreviousObject0(try Auth0.EventStreamCloudEventConnectionCreatedPreviousObject0.coder.parse(json: json))
                }
                if json.isObject && json["strategy"] == .string("okta") {
                    return .eventStreamCloudEventConnectionCreatedPreviousObject1(try Auth0.EventStreamCloudEventConnectionCreatedPreviousObject1.coder.parse(json: json))
                }
                if json.isObject && json["strategy"] == .string("samlp") {
                    return .eventStreamCloudEventConnectionCreatedPreviousObject2(try Auth0.EventStreamCloudEventConnectionCreatedPreviousObject2.coder.parse(json: json))
                }
                if json.isObject && json["strategy"] == .string("pingfederate") {
                    return .eventStreamCloudEventConnectionCreatedPreviousObject3(try Auth0.EventStreamCloudEventConnectionCreatedPreviousObject3.coder.parse(json: json))
                }
                if json.isObject && json["strategy"] == .string("adfs") {
                    return .eventStreamCloudEventConnectionCreatedPreviousObject4(try Auth0.EventStreamCloudEventConnectionCreatedPreviousObject4.coder.parse(json: json))
                }
                if json.isObject && json["strategy"] == .string("ad") {
                    return .eventStreamCloudEventConnectionCreatedPreviousObject5(try Auth0.EventStreamCloudEventConnectionCreatedPreviousObject5.coder.parse(json: json))
                }
                if json.isObject && json["strategy"] == .string("google-apps") {
                    return .eventStreamCloudEventConnectionCreatedPreviousObject6(try Auth0.EventStreamCloudEventConnectionCreatedPreviousObject6.coder.parse(json: json))
                }
                if json.isObject && json["strategy"] == .string("waad") {
                    return .eventStreamCloudEventConnectionCreatedPreviousObject7(try Auth0.EventStreamCloudEventConnectionCreatedPreviousObject7.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .eventStreamCloudEventConnectionCreatedPreviousObject0(let value): try Auth0.EventStreamCloudEventConnectionCreatedPreviousObject0.coder.json(value)
                case .eventStreamCloudEventConnectionCreatedPreviousObject1(let value): try Auth0.EventStreamCloudEventConnectionCreatedPreviousObject1.coder.json(value)
                case .eventStreamCloudEventConnectionCreatedPreviousObject2(let value): try Auth0.EventStreamCloudEventConnectionCreatedPreviousObject2.coder.json(value)
                case .eventStreamCloudEventConnectionCreatedPreviousObject3(let value): try Auth0.EventStreamCloudEventConnectionCreatedPreviousObject3.coder.json(value)
                case .eventStreamCloudEventConnectionCreatedPreviousObject4(let value): try Auth0.EventStreamCloudEventConnectionCreatedPreviousObject4.coder.json(value)
                case .eventStreamCloudEventConnectionCreatedPreviousObject5(let value): try Auth0.EventStreamCloudEventConnectionCreatedPreviousObject5.coder.json(value)
                case .eventStreamCloudEventConnectionCreatedPreviousObject6(let value): try Auth0.EventStreamCloudEventConnectionCreatedPreviousObject6.coder.json(value)
                case .eventStreamCloudEventConnectionCreatedPreviousObject7(let value): try Auth0.EventStreamCloudEventConnectionCreatedPreviousObject7.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
