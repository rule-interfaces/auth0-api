import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_2
public import Coder
public import IETF_RFC_3339

extension Auth0.Path.Client {
    public struct CredentialsStep: Sendable {
        package let contract: Auth0Contracts.API
        package let clientId: String
        package let credentialId: String
    }
}

extension Auth0.Path.Client {
    public func credentials(_ credentialId: String) -> Auth0.Path.Client.CredentialsStep { .init(contract: contract, clientId: clientId, credentialId: credentialId) }
}

extension Auth0.Path.Client.CredentialsStep {
    public func get() async throws(Auth0.Failure) -> Auth0.GetClientCredentialResponseContent {
        try await self.contract.clients.credentials.get(clientId: self.clientId, credentialId: self.credentialId)
    }

    public func update(expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) async throws(Auth0.Failure) -> Auth0.PatchClientCredentialResponseContent {
        try await self.contract.clients.credentials.update(clientId: self.clientId, credentialId: self.credentialId, Auth0Contracts1.Clients.Credentials.Request.Update(expiresAt: expiresAt))
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.clients.credentials.delete(clientId: self.clientId, credentialId: self.credentialId) }
}
