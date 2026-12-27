import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_5
public import Auth0_Types_6

extension Auth0.Path {
    public struct LogStreams: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var logStreams: Auth0.Path.LogStreams { .init(contract: contract) }
}

extension Auth0.Path.LogStreams {
    public func list() async throws(Auth0.Failure) -> [Auth0.LogStreamResponseSchema] { try await self.contract.logStreams.list() }

    public func create(_ request: Auth0.CreateLogStreamRequestContent) async throws(Auth0.Failure) -> Auth0.CreateLogStreamResponseContent { try await self.contract.logStreams.create(request) }
}
