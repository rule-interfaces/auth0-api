import Coder_Macros
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientSessionTransferDelegationConfiguration: Hashable, Sendable, JSON.Coded {
        @Absent(Auth0.ClientSessionTransferDelegationConfiguration.EnforceDeviceBinding.ip)
        public let enforceDeviceBinding: Auth0.ClientSessionTransferDelegationConfiguration.EnforceDeviceBinding
        public var allowDelegatedAccess: Bool?

        public init(allowDelegatedAccess: Bool? = nil) {
            self.allowDelegatedAccess = allowDelegatedAccess
            self.enforceDeviceBinding = .ip
        }

        private init(enforceDeviceBinding: Auth0.ClientSessionTransferDelegationConfiguration.EnforceDeviceBinding, allowDelegatedAccess: Bool?) {
            self.enforceDeviceBinding = enforceDeviceBinding
            self.allowDelegatedAccess = allowDelegatedAccess
        }
    }
}

extension Auth0.ClientSessionTransferDelegationConfiguration.EnforceDeviceBinding {
    public var description: String { rawValue }
}

extension Auth0.ClientSessionTransferDelegationConfiguration {
    public enum EnforceDeviceBinding: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ip
    }
}
