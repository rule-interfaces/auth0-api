public import Auth0_Types_1
public import Auth0_Types_2
public import JSON

extension Auth0 {
    public enum SegmentMatchExpression: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case segmentContainsExpression(Auth0.SegmentContainsExpression)
        indirect case segmentStartsWithExpression(Auth0.SegmentStartsWithExpression)
        indirect case segmentEndsWithExpression(Auth0.SegmentEndsWithExpression)
        indirect case segmentExistsExpression(Auth0.SegmentExistsExpression)
        case other(JSON)
    }
}

extension Auth0.SegmentMatchExpression {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Auth0.has(json, ["contains"]) { return .segmentContainsExpression(try Auth0.SegmentContainsExpression.coder.parse(json: json)) }
                if json.isObject && Auth0.has(json, ["starts_with"]) { return .segmentStartsWithExpression(try Auth0.SegmentStartsWithExpression.coder.parse(json: json)) }
                if json.isObject && Auth0.has(json, ["ends_with"]) { return .segmentEndsWithExpression(try Auth0.SegmentEndsWithExpression.coder.parse(json: json)) }
                if json.isObject && Auth0.has(json, ["exists"]) { return .segmentExistsExpression(try Auth0.SegmentExistsExpression.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .segmentContainsExpression(let value): try Auth0.SegmentContainsExpression.coder.json(value)
                case .segmentStartsWithExpression(let value): try Auth0.SegmentStartsWithExpression.coder.json(value)
                case .segmentEndsWithExpression(let value): try Auth0.SegmentEndsWithExpression.coder.json(value)
                case .segmentExistsExpression(let value): try Auth0.SegmentExistsExpression.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
