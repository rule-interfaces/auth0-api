import Auth0_Contracts_4
public import Auth0_Types

extension Auth0.Path.Users.Item.Multifactor.Actions {
    public struct InvalidateRememberBrowser: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Users.Item.Multifactor.Actions {
    public var invalidateRememberBrowser: Auth0.Path.Users.Item.Multifactor.Actions.InvalidateRememberBrowser { .init(contract: contract, id: id) }
}

extension Auth0.Path.Users.Item.Multifactor.Actions.InvalidateRememberBrowser {
    public func callAsFunction() async throws(Auth0.Failure) { try await self.contract.users.multifactor.actions.invalidateRememberBrowser(id: self.id) }
}
