public import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_2

extension Auth0.Path.AttackProtection {
    public struct PhoneProviderProtection: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.AttackProtection {
    public var phoneProviderProtection: Auth0.Path.AttackProtection.PhoneProviderProtection { .init(contract: contract) }
}

extension Auth0.Path.AttackProtection.PhoneProviderProtection {
    public func get() async throws(Auth0.Failure) -> Auth0.GetPhoneProviderProtectionResponseContent { try await self.contract.attackProtection.phoneProviderProtection.get() }

    public func update(type: Auth0Contracts1.AttackProtection.PhoneProviderProtection.Request.Update.TypeValue) async throws(Auth0.Failure) -> Auth0.PatchPhoneProviderProtectionResponseContent {
        try await self.contract.attackProtection.phoneProviderProtection.update(Auth0Contracts1.AttackProtection.PhoneProviderProtection.Request.Update(type: type))
    }
}
