public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionBindingRef: Hashable, Sendable, JSON.Coded {
        public var type: Auth0.ActionBindingRef.TypeValue?
        public var value: String?
        @Rest
        public var additional: [String: JSON]

        public init(type: Auth0.ActionBindingRef.TypeValue? = nil, value: String? = nil, additional: [String: JSON] = [:]) {
            self.type = type
            self.value = value
            self.additional = additional
        }
    }
}

extension Auth0.ActionBindingRef.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "binding_id": .bindingId
            case "action_id": .actionId
            case "action_name": .actionName
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bindingId: "binding_id"
        case .actionId: "action_id"
        case .actionName: "action_name"
        case .other(let value): value
        }
    }
}

extension Auth0.ActionBindingRef {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bindingId
        case actionId
        case actionName
        case other(String)
    }
}
