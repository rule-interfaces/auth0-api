public import Auth0_Types_1
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImportEncryptionKeyResponseContent: Hashable, Sendable, JSON.Coded {
        public var kid: String
        public var type: Auth0.ImportEncryptionKeyResponseContent.TypeValue
        public var state: Auth0.ImportEncryptionKeyResponseContent.State
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var parentKid: String?
        public var publicKey: String?

        public init(
            kid: String,
            type: Auth0.ImportEncryptionKeyResponseContent.TypeValue,
            state: Auth0.ImportEncryptionKeyResponseContent.State,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            parentKid: String? = nil,
            publicKey: String? = nil
        ) {
            self.kid = kid
            self.type = type
            self.state = state
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.parentKid = parentKid
            self.publicKey = publicKey
        }
    }
}

extension Auth0.ImportEncryptionKeyResponseContent.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "customer-provided-root-key": .customerProvidedRootKey
            case "environment-root-key": .environmentRootKey
            case "tenant-master-key": .tenantMasterKey
            case "tenant-encryption-key": .tenantEncryptionKey
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customerProvidedRootKey: "customer-provided-root-key"
        case .environmentRootKey: "environment-root-key"
        case .tenantMasterKey: "tenant-master-key"
        case .tenantEncryptionKey: "tenant-encryption-key"
        case .other(let value): value
        }
    }
}

extension Auth0.ImportEncryptionKeyResponseContent.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pre-activation": .preActivation
            case "active": .active
            case "deactivated": .deactivated
            case "destroyed": .destroyed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preActivation: "pre-activation"
        case .active: "active"
        case .deactivated: "deactivated"
        case .destroyed: "destroyed"
        case .other(let value): value
        }
    }
}

extension Auth0.ImportEncryptionKeyResponseContent {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customerProvidedRootKey
        case environmentRootKey
        case tenantMasterKey
        case tenantEncryptionKey
        case other(String)
    }
}

extension Auth0.ImportEncryptionKeyResponseContent {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preActivation
        case active
        case deactivated
        case destroyed
        case other(String)
    }
}
