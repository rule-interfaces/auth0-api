import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_6

extension Auth0.Path.Clients.Cimd {
    public struct Preview: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Clients.Cimd {
    public var preview: Auth0.Path.Clients.Cimd.Preview { .init(contract: contract) }
}

extension Auth0.Path.Clients.Cimd.Preview {
    public func callAsFunction(externalClientId: String) async throws(Auth0.Failure) -> Auth0.PreviewCimdMetadataResponseContent {
        try await self.contract.clients.cimd.preview(Auth0Contracts1.Clients.Cimd.Preview.RequestValues.CallAsFunction(externalClientId: externalClientId))
    }
}
