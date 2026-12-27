public import Auth0_Types_1
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailAttribute: Hashable, Sendable, JSON.Coded {
        public var identifier: Auth0.EmailAttributeIdentifier?
        public var unique: Bool?
        public var profileRequired: Bool?
        public var verificationMethod: Auth0.EmailAttribute.VerificationMethod?
        public var signup: Auth0.SignupVerified?

        public init(
            identifier: Auth0.EmailAttributeIdentifier? = nil,
            unique: Bool? = nil,
            profileRequired: Bool? = nil,
            verificationMethod: Auth0.EmailAttribute.VerificationMethod? = nil,
            signup: Auth0.SignupVerified? = nil
        ) {
            self.identifier = identifier
            self.unique = unique
            self.profileRequired = profileRequired
            self.verificationMethod = verificationMethod
            self.signup = signup
        }
    }
}

extension Auth0.EmailAttribute.VerificationMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "link": .link
            case "otp": .otp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .link: "link"
        case .otp: "otp"
        case .other(let value): value
        }
    }
}

extension Auth0.EmailAttribute {
    public enum VerificationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case link
        case otp
        case other(String)
    }
}
