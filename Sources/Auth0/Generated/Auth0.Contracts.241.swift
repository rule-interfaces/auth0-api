import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_4

extension Auth0.Path.UserBlocks {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.UserBlocks {
    public func callAsFunction(_ id: String) -> Auth0.Path.UserBlocks.Item { .init(contract: contract, id: id) }
}

extension Auth0.Path.UserBlocks.Item {
    public func list(considerBruteForceEnablement: Bool? = nil) async throws(Auth0.Failure) -> Auth0.ListUserBlocksResponseContent {
        try await self.contract.userBlocks.list(id: self.id, Auth0Contracts4.UserBlocks.Request.ListQuery(considerBruteForceEnablement: considerBruteForceEnablement))
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.userBlocks.delete(id: self.id) }
}
