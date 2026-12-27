public import Auth0_Types_1
public import Auth0_Types_3
public import Auth0_Types_5
public import JSON

extension Auth0 {
    public enum EventStreamCloudEventConnectionDeletedPreviousObject: Hashable, Sendable, JSON.Coded {
        indirect case eventStreamCloudEventConnectionDeletedPreviousObject0(Auth0.EventStreamCloudEventConnectionDeletedPreviousObject0)
        indirect case eventStreamCloudEventConnectionDeletedPreviousObject1(Auth0.EventStreamCloudEventConnectionDeletedPreviousObject1)
        indirect case eventStreamCloudEventConnectionDeletedPreviousObject2(Auth0.EventStreamCloudEventConnectionDeletedPreviousObject2)
        indirect case eventStreamCloudEventConnectionDeletedPreviousObject3(Auth0.EventStreamCloudEventConnectionDeletedPreviousObject3)
        indirect case eventStreamCloudEventConnectionDeletedPreviousObject4(Auth0.EventStreamCloudEventConnectionDeletedPreviousObject4)
        indirect case eventStreamCloudEventConnectionDeletedPreviousObject5(Auth0.EventStreamCloudEventConnectionDeletedPreviousObject5)
        indirect case eventStreamCloudEventConnectionDeletedPreviousObject6(Auth0.EventStreamCloudEventConnectionDeletedPreviousObject6)
        indirect case eventStreamCloudEventConnectionDeletedPreviousObject7(Auth0.EventStreamCloudEventConnectionDeletedPreviousObject7)
        case other(JSON)
    }
}

extension Auth0.EventStreamCloudEventConnectionDeletedPreviousObject {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["strategy"] == .string("oidc") {
                    return .eventStreamCloudEventConnectionDeletedPreviousObject0(try Auth0.EventStreamCloudEventConnectionDeletedPreviousObject0.coder.parse(json: json))
                }
                if json.isObject && json["strategy"] == .string("okta") {
                    return .eventStreamCloudEventConnectionDeletedPreviousObject1(try Auth0.EventStreamCloudEventConnectionDeletedPreviousObject1.coder.parse(json: json))
                }
                if json.isObject && json["strategy"] == .string("samlp") {
                    return .eventStreamCloudEventConnectionDeletedPreviousObject2(try Auth0.EventStreamCloudEventConnectionDeletedPreviousObject2.coder.parse(json: json))
                }
                if json.isObject && json["strategy"] == .string("pingfederate") {
                    return .eventStreamCloudEventConnectionDeletedPreviousObject3(try Auth0.EventStreamCloudEventConnectionDeletedPreviousObject3.coder.parse(json: json))
                }
                if json.isObject && json["strategy"] == .string("adfs") {
                    return .eventStreamCloudEventConnectionDeletedPreviousObject4(try Auth0.EventStreamCloudEventConnectionDeletedPreviousObject4.coder.parse(json: json))
                }
                if json.isObject && json["strategy"] == .string("ad") {
                    return .eventStreamCloudEventConnectionDeletedPreviousObject5(try Auth0.EventStreamCloudEventConnectionDeletedPreviousObject5.coder.parse(json: json))
                }
                if json.isObject && json["strategy"] == .string("google-apps") {
                    return .eventStreamCloudEventConnectionDeletedPreviousObject6(try Auth0.EventStreamCloudEventConnectionDeletedPreviousObject6.coder.parse(json: json))
                }
                if json.isObject && json["strategy"] == .string("waad") {
                    return .eventStreamCloudEventConnectionDeletedPreviousObject7(try Auth0.EventStreamCloudEventConnectionDeletedPreviousObject7.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .eventStreamCloudEventConnectionDeletedPreviousObject0(let value): try Auth0.EventStreamCloudEventConnectionDeletedPreviousObject0.coder.json(value)
                case .eventStreamCloudEventConnectionDeletedPreviousObject1(let value): try Auth0.EventStreamCloudEventConnectionDeletedPreviousObject1.coder.json(value)
                case .eventStreamCloudEventConnectionDeletedPreviousObject2(let value): try Auth0.EventStreamCloudEventConnectionDeletedPreviousObject2.coder.json(value)
                case .eventStreamCloudEventConnectionDeletedPreviousObject3(let value): try Auth0.EventStreamCloudEventConnectionDeletedPreviousObject3.coder.json(value)
                case .eventStreamCloudEventConnectionDeletedPreviousObject4(let value): try Auth0.EventStreamCloudEventConnectionDeletedPreviousObject4.coder.json(value)
                case .eventStreamCloudEventConnectionDeletedPreviousObject5(let value): try Auth0.EventStreamCloudEventConnectionDeletedPreviousObject5.coder.json(value)
                case .eventStreamCloudEventConnectionDeletedPreviousObject6(let value): try Auth0.EventStreamCloudEventConnectionDeletedPreviousObject6.coder.json(value)
                case .eventStreamCloudEventConnectionDeletedPreviousObject7(let value): try Auth0.EventStreamCloudEventConnectionDeletedPreviousObject7.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
