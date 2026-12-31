public import Auth0_Types_1
public import JSON

extension Auth0 {
    public enum EventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemPasswordlessUserId: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Auth0.EventStreamCloudEventUserUpdatedPreviousObjectIdentitiesItemPasswordlessUserId {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
