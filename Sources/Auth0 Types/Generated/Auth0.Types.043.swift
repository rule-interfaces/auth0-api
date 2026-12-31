public import Auth0_Types_1
public import Auth0_Types_5
public import JSON

extension Auth0 {
    public enum FormNode: Hashable, Sendable, JSON.Coded {
        indirect case formFlow(Auth0.FormFlow)
        indirect case formRouter(Auth0.FormRouter)
        indirect case formStep(Auth0.FormStep)
        case other(JSON)
    }
}

extension Auth0.FormNode {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("FLOW") { return .formFlow(try Auth0.FormFlow.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ROUTER") { return .formRouter(try Auth0.FormRouter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("STEP") { return .formStep(try Auth0.FormStep.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .formFlow(let value): try Auth0.FormFlow.coder.json(value)
                case .formRouter(let value): try Auth0.FormRouter.coder.json(value)
                case .formStep(let value): try Auth0.FormStep.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
