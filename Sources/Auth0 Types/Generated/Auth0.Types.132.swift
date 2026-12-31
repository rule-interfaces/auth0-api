public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_4
public import Auth0_Types_5
public import JSON

extension Auth0 {
    public enum FlowActionFlow: Hashable, Sendable, JSON.Coded {
        indirect case flowActionFlowBooleanCondition(Auth0.FlowActionFlowBooleanCondition)
        indirect case flowActionFlowDelayFlow(Auth0.FlowActionFlowDelayFlow)
        indirect case flowActionFlowDoNothing(Auth0.FlowActionFlowDoNothing)
        indirect case flowActionFlowErrorMessage(Auth0.FlowActionFlowErrorMessage)
        indirect case flowActionFlowMapValue(Auth0.FlowActionFlowMapValue)
        indirect case flowActionFlowReturnJson(Auth0.FlowActionFlowReturnJson)
        indirect case flowActionFlowStoreVars(Auth0.FlowActionFlowStoreVars)
        case other(JSON)
    }
}

extension Auth0.FlowActionFlow {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("FLOW") && json["action"] == .string("BOOLEAN_CONDITION") {
                    return .flowActionFlowBooleanCondition(try Auth0.FlowActionFlowBooleanCondition.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("FLOW") && json["action"] == .string("DELAY_FLOW") {
                    return .flowActionFlowDelayFlow(try Auth0.FlowActionFlowDelayFlow.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("FLOW") && json["action"] == .string("ERROR_MESSAGE") {
                    return .flowActionFlowErrorMessage(try Auth0.FlowActionFlowErrorMessage.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("FLOW") && json["action"] == .string("MAP_VALUE") {
                    return .flowActionFlowMapValue(try Auth0.FlowActionFlowMapValue.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("FLOW") && json["action"] == .string("RETURN_JSON") {
                    return .flowActionFlowReturnJson(try Auth0.FlowActionFlowReturnJson.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("FLOW") && json["action"] == .string("STORE_VARS") {
                    return .flowActionFlowStoreVars(try Auth0.FlowActionFlowStoreVars.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("FLOW") && json["action"] == .string("DO_NOTHING") {
                    return .flowActionFlowDoNothing(try Auth0.FlowActionFlowDoNothing.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flowActionFlowBooleanCondition(let value): try Auth0.FlowActionFlowBooleanCondition.coder.json(value)
                case .flowActionFlowDelayFlow(let value): try Auth0.FlowActionFlowDelayFlow.coder.json(value)
                case .flowActionFlowDoNothing(let value): try Auth0.FlowActionFlowDoNothing.coder.json(value)
                case .flowActionFlowErrorMessage(let value): try Auth0.FlowActionFlowErrorMessage.coder.json(value)
                case .flowActionFlowMapValue(let value): try Auth0.FlowActionFlowMapValue.coder.json(value)
                case .flowActionFlowReturnJson(let value): try Auth0.FlowActionFlowReturnJson.coder.json(value)
                case .flowActionFlowStoreVars(let value): try Auth0.FlowActionFlowStoreVars.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
