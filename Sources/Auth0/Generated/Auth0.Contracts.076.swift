import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_6

extension Auth0.Path.CustomDomains {
    public struct Default: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.CustomDomains {
    public var `default`: Auth0.Path.CustomDomains.Default { .init(contract: contract) }
}

extension Auth0.Path.CustomDomains.Default {
    public func get() async throws(Auth0.Failure) -> Auth0.GetDefaultDomainResponseContent { try await self.contract.customDomains.`default`.get() }

    public func update(domain: String) async throws(Auth0.Failure) -> Auth0.UpdateDefaultDomainResponseContent {
        try await self.contract.customDomains.`default`.update(Auth0Contracts2.CustomDomains.Default.Request.Update(domain: domain))
    }
}
