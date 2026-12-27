public import Auth0_Types_1
public import JSON

extension Auth0 {
    public enum EventStreamCloudEventOrgConnectionUpdatedPreviousObjectOrganizationMemberAccessLevel: Hashable, Sendable, JSON.Coded {
        indirect case none(String)
        indirect case readonly(String)
        indirect case limited(String)
        indirect case full(String)
        case other(JSON)
    }
}

extension Auth0.EventStreamCloudEventOrgConnectionUpdatedPreviousObjectOrganizationMemberAccessLevel {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("none")].contains(json) { return .none(try String.coder.parse(json: json)) }
                if json.isString && [.string("readonly")].contains(json) { return .readonly(try String.coder.parse(json: json)) }
                if json.isString && [.string("limited")].contains(json) { return .limited(try String.coder.parse(json: json)) }
                if json.isString && [.string("full")].contains(json) { return .full(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .none(let value): try String.coder.json(value)
                case .readonly(let value): try String.coder.json(value)
                case .limited(let value): try String.coder.json(value)
                case .full(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
