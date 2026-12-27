public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCrossAppAccessResourceApp: Hashable, Sendable, JSON.Coded {
        public var status: Auth0.CreateCrossAppAccessResourceApp.Status

        public init(status: Auth0.CreateCrossAppAccessResourceApp.Status) {
            self.status = status
        }
    }
}

extension Auth0.CreateCrossAppAccessResourceApp.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Auth0.CreateCrossAppAccessResourceApp {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}
