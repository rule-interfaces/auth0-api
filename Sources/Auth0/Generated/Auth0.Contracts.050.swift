import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_6
public import HTTP
public import HTTP_Router_Reply

extension Auth0.Path.Clients.Cimd {
    public struct Register: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Clients.Cimd {
    public var register: Auth0.Path.Clients.Cimd.Register { .init(contract: contract) }
}

extension Auth0.Path.Clients.Cimd.Register {
    public func callAsFunction(externalClientId: String) async throws(Auth0.Failure) -> Auth0.RegisterCimdClientResponseContent {
        try await self.contract.clients.cimd.register(Auth0Contracts1.Clients.Cimd.Register.RequestValues.CallAsFunction(externalClientId: externalClientId)).body
    }

    public func reply(externalClientId: String) async throws(Auth0.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Auth0.RegisterCimdClientResponseContent> {
        try await self.contract.clients.cimd.register(Auth0Contracts1.Clients.Cimd.Register.RequestValues.CallAsFunction(externalClientId: externalClientId))
    }
}
