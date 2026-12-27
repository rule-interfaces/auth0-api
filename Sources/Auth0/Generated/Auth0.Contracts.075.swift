public import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_4
public import Auth0_Types_6
public import Coder
public import Domain

extension Auth0.Path {
    public struct CustomDomains: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var customDomains: Auth0.Path.CustomDomains { .init(contract: contract) }
}

extension Auth0.Path.CustomDomains {
    public func list(
        take: Int64? = nil,
        from: String? = nil,
        q: String? = nil,
        fields: String? = nil,
        includeFields: Bool? = nil,
        sort: String? = nil
    ) async throws(Auth0.Failure) -> Auth0.ListCustomDomainsResponseContent {
        try await self.contract.customDomains.list(Auth0Contracts2.CustomDomains.Request.ListQuery(take: take, from: from, q: q, fields: fields, includeFields: includeFields, sort: sort))
    }

    public func create(
        domain: String,
        type: Auth0Contracts2.CustomDomains.Request.Create.TypeValue,
        customClientIpHeader: Auth0Contracts2.CustomDomains.Request.Create.CustomClientIpHeader? = nil,
        domainMetadata: [String: String]? = nil,
        relyingPartyIdentifier: Coder::Coder.Text<Domain::Domain>? = nil
    ) async throws(Auth0.Failure) -> Auth0.CreateCustomDomainResponseContent {
        try await self.contract.customDomains.create(
            Auth0Contracts2.CustomDomains.Request.Create(
                domain: domain,
                type: type,
                customClientIpHeader: customClientIpHeader,
                domainMetadata: domainMetadata,
                relyingPartyIdentifier: relyingPartyIdentifier
            )
        )
    }
}
