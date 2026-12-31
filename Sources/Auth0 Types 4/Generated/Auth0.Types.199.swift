public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionFlowDelayFlowParams: Hashable, Sendable, JSON.Coded {
        public var number: Auth0.FlowActionFlowDelayFlowParamsNumber
        public var units: Auth0.FlowActionFlowDelayFlowParams.Units?

        public init(number: Auth0.FlowActionFlowDelayFlowParamsNumber, units: Auth0.FlowActionFlowDelayFlowParams.Units? = nil) {
            self.number = number
            self.units = units
        }
    }
}

extension Auth0.FlowActionFlowDelayFlowParams.Units {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SECONDS": .seconds
            case "MINUTES": .minutes
            case "HOURS": .hours
            case "DAYS": .days
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .seconds: "SECONDS"
        case .minutes: "MINUTES"
        case .hours: "HOURS"
        case .days: "DAYS"
        case .other(let value): value
        }
    }
}

extension Auth0.FlowActionFlowDelayFlowParams {
    public enum Units: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case seconds
        case minutes
        case hours
        case days
        case other(String)
    }
}
