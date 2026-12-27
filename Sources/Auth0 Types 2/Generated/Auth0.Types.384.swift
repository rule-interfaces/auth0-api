public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormBlockImageConfig: Hashable, Sendable, JSON.Coded {
        public var src: String
        public var position: Auth0.FormBlockImageConfig.Position?
        public var height: Double?

        public init(src: String, position: Auth0.FormBlockImageConfig.Position? = nil, height: Double? = nil) {
            self.src = src
            self.position = position
            self.height = height
        }
    }
}

extension Auth0.FormBlockImageConfig.Position {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LEFT": .left
            case "CENTER": .center
            case "RIGHT": .right
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .left: "LEFT"
        case .center: "CENTER"
        case .right: "RIGHT"
        case .other(let value): value
        }
    }
}

extension Auth0.FormBlockImageConfig {
    public enum Position: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case left
        case center
        case right
        case other(String)
    }
}
