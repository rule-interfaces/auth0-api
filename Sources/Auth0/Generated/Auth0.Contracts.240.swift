import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_4

extension Auth0.Path {
    public struct UserBlocks: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var userBlocks: Auth0.Path.UserBlocks { .init(contract: contract) }
}

extension Auth0.Path.UserBlocks {
    public func get(identifier: String, considerBruteForceEnablement: Bool? = nil) async throws(Auth0.Failure) -> Auth0.ListUserBlocksByIdentifierResponseContent {
        try await self.contract.userBlocks.get(Auth0Contracts4.UserBlocks.Request.GetQuery(identifier: identifier, considerBruteForceEnablement: considerBruteForceEnablement))
    }

    public func delete(identifier: String) async throws(Auth0.Failure) { try await self.contract.userBlocks.delete(Auth0Contracts4.UserBlocks.Request.DeleteQuery(identifier: identifier)) }
}
