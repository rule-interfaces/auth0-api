import Auth0_Contracts_3
public import Auth0_Types

extension Auth0.Path.Hooks.Item {
    public struct Secrets: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Hooks.Item {
    public var secrets: Auth0.Path.Hooks.Item.Secrets { .init(contract: contract, id: id) }
}

extension Auth0.Path.Hooks.Item.Secrets {
    public func get() async throws(Auth0.Failure) -> [String: String] { try await self.contract.hooks.secrets.get(id: self.id) }

    public func create(_ request: [String: String]) async throws(Auth0.Failure) { try await self.contract.hooks.secrets.create(id: self.id, request) }

    public func update(_ request: [String: String]) async throws(Auth0.Failure) { try await self.contract.hooks.secrets.update(id: self.id, request) }

    public func delete(_ request: [String]) async throws(Auth0.Failure) { try await self.contract.hooks.secrets.delete(id: self.id, request) }
}
