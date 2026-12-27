public import Auth0_Types

extension Auth0.Path.SelfServiceProfiles.Item {
    public struct CustomText: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.SelfServiceProfiles.Item {
    public var customText: Auth0.Path.SelfServiceProfiles.Item.CustomText { .init(contract: contract, id: id) }
}
