public import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_2
public import Auth0_Types_3
public import Auth0_Types_4
public import Auth0_Types_6
public import Coder
public import Domain
public import IETF_RFC_9562

extension Auth0.Path.Users.Item {
    public struct AuthenticationMethods: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Users.Item {
    public var authenticationMethods: Auth0.Path.Users.Item.AuthenticationMethods { .init(contract: contract, id: id) }
}

extension Auth0.Path.Users.Item.AuthenticationMethods {
    public func list(page: Int64? = nil, perPage: Int64? = nil, includeTotals: Bool? = nil) async throws(Auth0.Failure) -> Auth0.ListUserAuthenticationMethodsResponseContent {
        try await self.contract.users.authenticationMethods.list(id: self.id, Auth0Contracts4.Users.AuthenticationMethods.Request.ListQuery(page: page, perPage: perPage, includeTotals: includeTotals))
    }

    public func create(
        type: Auth0Contracts4.Users.AuthenticationMethods.Request.Create.TypeValue,
        name: String? = nil,
        totpSecret: String? = nil,
        phoneNumber: String? = nil,
        email: String? = nil,
        preferredAuthenticationMethod: Auth0Contracts4.Users.AuthenticationMethods.Request.Create.PreferredAuthenticationMethod? = nil,
        keyId: String? = nil,
        publicKey: String? = nil,
        aaguid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        relyingPartyIdentifier: Coder::Coder.Text<Domain::Domain>? = nil,
        credentialDeviceType: Auth0Contracts4.Users.AuthenticationMethods.Request.Create.CredentialDeviceType? = nil,
        credentialBackedUp: Bool? = nil,
        identityUserId: String? = nil,
        userAgent: String? = nil,
        userHandle: String? = nil,
        transports: [String]? = nil
    ) async throws(Auth0.Failure) -> Auth0.CreateUserAuthenticationMethodResponseContent {
        try await self.contract.users.authenticationMethods.create(
            id: self.id,
            Auth0Contracts4.Users.AuthenticationMethods.Request.Create(
                type: type,
                name: name,
                totpSecret: totpSecret,
                phoneNumber: phoneNumber,
                email: email,
                preferredAuthenticationMethod: preferredAuthenticationMethod,
                keyId: keyId,
                publicKey: publicKey,
                aaguid: aaguid,
                relyingPartyIdentifier: relyingPartyIdentifier,
                credentialDeviceType: credentialDeviceType,
                credentialBackedUp: credentialBackedUp,
                identityUserId: identityUserId,
                userAgent: userAgent,
                userHandle: userHandle,
                transports: transports
            )
        )
    }

    public func replace(_ request: [Auth0.SetUserAuthenticationMethods]) async throws(Auth0.Failure) -> [Auth0.SetUserAuthenticationMethodResponseContent] {
        try await self.contract.users.authenticationMethods.replace(id: self.id, request)
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.users.authenticationMethods.delete(id: self.id) }
}
