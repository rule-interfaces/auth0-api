public import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_2
public import Coder
public import IETF_RFC_3339

extension Auth0.Path.Client {
    public struct Credentials: Sendable {
        package let contract: Auth0Contracts.API
        package let clientId: String
    }
}

extension Auth0.Path.Client {
    public var credentials: Auth0.Path.Client.Credentials { .init(contract: contract, clientId: clientId) }
}

extension Auth0.Path.Client.Credentials {
    public func list() async throws(Auth0.Failure) -> [Auth0.ClientCredential] { try await self.contract.clients.credentials.list(clientId: self.clientId) }

    public func create(
        credentialType: Auth0Contracts1.Clients.Credentials.Request.Create.CredentialType,
        name: String? = nil,
        subjectDn: String? = nil,
        pem: String? = nil,
        alg: Auth0Contracts1.Clients.Credentials.Request.Create.Alg? = nil,
        parseExpiryFromCert: Bool? = nil,
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        kid: String? = nil
    ) async throws(Auth0.Failure) -> Auth0.PostClientCredentialResponseContent {
        try await self.contract.clients.credentials.create(
            clientId: self.clientId,
            Auth0Contracts1.Clients.Credentials.Request.Create(
                credentialType: credentialType,
                name: name,
                subjectDn: subjectDn,
                pem: pem,
                alg: alg,
                parseExpiryFromCert: parseExpiryFromCert,
                expiresAt: expiresAt,
                kid: kid
            )
        )
    }
}
