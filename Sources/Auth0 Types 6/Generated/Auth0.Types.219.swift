public import Auth0_Types_1
public import Auth0_Types_3
public import Auth0_Types_5
public import JSON

extension Auth0 {
    public enum EventStreamCloudEventConnectionUpdatedPreviousObject: Hashable, Sendable, JSON.Coded {
        indirect case eventStreamCloudEventConnectionUpdatedPreviousObject0(Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject0)
        indirect case eventStreamCloudEventConnectionUpdatedPreviousObject1(Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject1)
        indirect case eventStreamCloudEventConnectionUpdatedPreviousObject2(Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject2)
        indirect case eventStreamCloudEventConnectionUpdatedPreviousObject3(Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject3)
        indirect case eventStreamCloudEventConnectionUpdatedPreviousObject4(Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject4)
        indirect case eventStreamCloudEventConnectionUpdatedPreviousObject5(Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject5)
        indirect case eventStreamCloudEventConnectionUpdatedPreviousObject6(Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject6)
        indirect case eventStreamCloudEventConnectionUpdatedPreviousObject7(Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject7)
        case other(JSON)
    }
}

extension Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["strategy"] == .string("oidc") {
                    return .eventStreamCloudEventConnectionUpdatedPreviousObject0(try Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject0.coder.parse(json: json))
                }
                if json.isObject && json["strategy"] == .string("okta") {
                    return .eventStreamCloudEventConnectionUpdatedPreviousObject1(try Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject1.coder.parse(json: json))
                }
                if json.isObject && json["strategy"] == .string("samlp") {
                    return .eventStreamCloudEventConnectionUpdatedPreviousObject2(try Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject2.coder.parse(json: json))
                }
                if json.isObject && json["strategy"] == .string("pingfederate") {
                    return .eventStreamCloudEventConnectionUpdatedPreviousObject3(try Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject3.coder.parse(json: json))
                }
                if json.isObject && json["strategy"] == .string("adfs") {
                    return .eventStreamCloudEventConnectionUpdatedPreviousObject4(try Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject4.coder.parse(json: json))
                }
                if json.isObject && json["strategy"] == .string("ad") {
                    return .eventStreamCloudEventConnectionUpdatedPreviousObject5(try Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject5.coder.parse(json: json))
                }
                if json.isObject && json["strategy"] == .string("google-apps") {
                    return .eventStreamCloudEventConnectionUpdatedPreviousObject6(try Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject6.coder.parse(json: json))
                }
                if json.isObject && json["strategy"] == .string("waad") {
                    return .eventStreamCloudEventConnectionUpdatedPreviousObject7(try Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject7.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .eventStreamCloudEventConnectionUpdatedPreviousObject0(let value): try Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject0.coder.json(value)
                case .eventStreamCloudEventConnectionUpdatedPreviousObject1(let value): try Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject1.coder.json(value)
                case .eventStreamCloudEventConnectionUpdatedPreviousObject2(let value): try Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject2.coder.json(value)
                case .eventStreamCloudEventConnectionUpdatedPreviousObject3(let value): try Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject3.coder.json(value)
                case .eventStreamCloudEventConnectionUpdatedPreviousObject4(let value): try Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject4.coder.json(value)
                case .eventStreamCloudEventConnectionUpdatedPreviousObject5(let value): try Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject5.coder.json(value)
                case .eventStreamCloudEventConnectionUpdatedPreviousObject6(let value): try Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject6.coder.json(value)
                case .eventStreamCloudEventConnectionUpdatedPreviousObject7(let value): try Auth0.EventStreamCloudEventConnectionUpdatedPreviousObject7.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
