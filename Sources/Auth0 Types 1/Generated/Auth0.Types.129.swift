public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionPasswordOptionsComplexity: Hashable, Sendable, JSON.Coded {
        public var minLength: Int64?
        public var characterTypes: [Auth0.ConnectionPasswordOptionsComplexity.CharacterTypes]?
        public var characterTypeRule: Auth0.ConnectionPasswordOptionsComplexity.CharacterTypeRule?
        public var identicalCharacters: Auth0.ConnectionPasswordOptionsComplexity.IdenticalCharacters?
        public var sequentialCharacters: Auth0.ConnectionPasswordOptionsComplexity.SequentialCharacters?
        public var maxLengthExceeded: Auth0.ConnectionPasswordOptionsComplexity.MaxLengthExceeded?

        public init(
            minLength: Int64? = nil,
            characterTypes: [Auth0.ConnectionPasswordOptionsComplexity.CharacterTypes]? = nil,
            characterTypeRule: Auth0.ConnectionPasswordOptionsComplexity.CharacterTypeRule? = nil,
            identicalCharacters: Auth0.ConnectionPasswordOptionsComplexity.IdenticalCharacters? = nil,
            sequentialCharacters: Auth0.ConnectionPasswordOptionsComplexity.SequentialCharacters? = nil,
            maxLengthExceeded: Auth0.ConnectionPasswordOptionsComplexity.MaxLengthExceeded? = nil
        ) {
            self.minLength = minLength
            self.characterTypes = characterTypes
            self.characterTypeRule = characterTypeRule
            self.identicalCharacters = identicalCharacters
            self.sequentialCharacters = sequentialCharacters
            self.maxLengthExceeded = maxLengthExceeded
        }
    }
}

extension Auth0.ConnectionPasswordOptionsComplexity.CharacterTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "uppercase": .uppercase
            case "lowercase": .lowercase
            case "number": .number
            case "special": .special
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .uppercase: "uppercase"
        case .lowercase: "lowercase"
        case .number: "number"
        case .special: "special"
        case .other(let value): value
        }
    }
}

extension Auth0.ConnectionPasswordOptionsComplexity.CharacterTypeRule {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "three_of_four": .threeOfFour
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .threeOfFour: "three_of_four"
        case .other(let value): value
        }
    }
}

extension Auth0.ConnectionPasswordOptionsComplexity.IdenticalCharacters {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "block": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .block: "block"
        case .other(let value): value
        }
    }
}

extension Auth0.ConnectionPasswordOptionsComplexity.SequentialCharacters {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "block": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .block: "block"
        case .other(let value): value
        }
    }
}

extension Auth0.ConnectionPasswordOptionsComplexity.MaxLengthExceeded {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "truncate": .truncate
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .truncate: "truncate"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension Auth0.ConnectionPasswordOptionsComplexity {
    public enum CharacterTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case uppercase
        case lowercase
        case number
        case special
        case other(String)
    }
}

extension Auth0.ConnectionPasswordOptionsComplexity {
    public enum CharacterTypeRule: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case threeOfFour
        case other(String)
    }
}

extension Auth0.ConnectionPasswordOptionsComplexity {
    public enum IdenticalCharacters: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case block
        case other(String)
    }
}

extension Auth0.ConnectionPasswordOptionsComplexity {
    public enum SequentialCharacters: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case block
        case other(String)
    }
}

extension Auth0.ConnectionPasswordOptionsComplexity {
    public enum MaxLengthExceeded: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case truncate
        case error
        case other(String)
    }
}
