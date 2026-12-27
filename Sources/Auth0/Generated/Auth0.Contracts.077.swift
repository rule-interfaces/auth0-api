public import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_2
public import Auth0_Types_5
public import Coder
public import Domain

extension Auth0.Path.CustomDomains {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.CustomDomains {
    public func callAsFunction(_ id: String) -> Auth0.Path.CustomDomains.Item { .init(contract: contract, id: id) }
}

extension Auth0.Path.CustomDomains.Item {
    public func get() async throws(Auth0.Failure) -> Auth0.GetCustomDomainResponseContent { try await self.contract.customDomains.get(id: self.id) }

    public func update(
        customClientIpHeader: Auth0Contracts2.CustomDomains.Request.Update.CustomClientIpHeader? = nil,
        domainMetadata: [String: String]? = nil,
        relyingPartyIdentifier: Coder::Coder.Text<Domain::Domain>? = nil
    ) async throws(Auth0.Failure) -> Auth0.UpdateCustomDomainResponseContent {
        try await self.contract.customDomains.update(
            id: self.id,
            Auth0Contracts2.CustomDomains.Request.Update(customClientIpHeader: customClientIpHeader, domainMetadata: domainMetadata, relyingPartyIdentifier: relyingPartyIdentifier)
        )
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.customDomains.delete(id: self.id) }

    public func test() async throws(Auth0.Failure) -> Auth0.TestCustomDomainResponseContent { try await self.contract.customDomains.test(id: self.id) }

    public func verify() async throws(Auth0.Failure) -> Auth0.VerifyCustomDomainResponseContent { try await self.contract.customDomains.verify(id: self.id) }
}
