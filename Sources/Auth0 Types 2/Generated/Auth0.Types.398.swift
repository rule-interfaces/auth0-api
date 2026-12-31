public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormFieldPasswordConfig: Hashable, Sendable, JSON.Coded {
        public var hash: Auth0.FormFieldPasswordConfig.Hash?
        public var placeholder: String?
        public var minLength: Int64?
        public var maxLength: Int64?
        public var complexity: Bool?
        public var nist: Bool?
        public var strengthMeter: Bool?

        public init(
            hash: Auth0.FormFieldPasswordConfig.Hash? = nil,
            placeholder: String? = nil,
            minLength: Int64? = nil,
            maxLength: Int64? = nil,
            complexity: Bool? = nil,
            nist: Bool? = nil,
            strengthMeter: Bool? = nil
        ) {
            self.hash = hash
            self.placeholder = placeholder
            self.minLength = minLength
            self.maxLength = maxLength
            self.complexity = complexity
            self.nist = nist
            self.strengthMeter = strengthMeter
        }
    }
}

extension Auth0.FormFieldPasswordConfig.Hash {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "MD5": .md5
            case "SHA1": .sha1
            case "SHA256": .sha256
            case "SHA512": .sha512
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .md5: "MD5"
        case .sha1: "SHA1"
        case .sha256: "SHA256"
        case .sha512: "SHA512"
        case .other(let value): value
        }
    }
}

extension Auth0.FormFieldPasswordConfig {
    public enum Hash: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case md5
        case sha1
        case sha256
        case sha512
        case other(String)
    }
}
