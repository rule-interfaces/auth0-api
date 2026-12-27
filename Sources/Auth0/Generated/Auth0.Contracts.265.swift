public import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_4

extension Auth0.Path.Users.Item {
    public struct AuthenticationMethodsStep: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
        package let authenticationMethodId: String
    }
}

extension Auth0.Path.Users.Item {
    public func authenticationMethods(_ authenticationMethodId: String) -> Auth0.Path.Users.Item.AuthenticationMethodsStep {
        .init(contract: contract, id: id, authenticationMethodId: authenticationMethodId)
    }
}

extension Auth0.Path.Users.Item.AuthenticationMethodsStep {
    public func get() async throws(Auth0.Failure) -> Auth0.GetUserAuthenticationMethodResponseContent {
        try await self.contract.users.authenticationMethods.get(id: self.id, authenticationMethodId: self.authenticationMethodId)
    }

    public func update(
        name: String? = nil,
        preferredAuthenticationMethod: Auth0Contracts4.Users.AuthenticationMethods.Request.Update.PreferredAuthenticationMethod? = nil
    ) async throws(Auth0.Failure) -> Auth0.UpdateUserAuthenticationMethodResponseContent {
        try await self.contract.users.authenticationMethods.update(
            id: self.id,
            authenticationMethodId: self.authenticationMethodId,
            Auth0Contracts4.Users.AuthenticationMethods.Request.Update(name: name, preferredAuthenticationMethod: preferredAuthenticationMethod)
        )
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.users.authenticationMethods.delete(id: self.id, authenticationMethodId: self.authenticationMethodId) }
}
