public import Auth0_Types

extension Auth0.Path.Organizations.Item {
    public struct MembersStep: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
        package let userId: String
    }
}

extension Auth0.Path.Organizations.Item {
    public func members(_ userId: String) -> Auth0.Path.Organizations.Item.MembersStep { .init(contract: contract, id: id, userId: userId) }
}
