public import Auth0_Contracts_3
public import Auth0_Types
public import HTTP
public import HTTP_Router_Reply

extension Auth0.Path.Jobs.Item {
    public struct Errors: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Jobs.Item {
    public var errors: Auth0.Path.Jobs.Item.Errors { .init(contract: contract, id: id) }
}

extension Auth0.Path.Jobs.Item.Errors {
    public func get() async throws(Auth0.Failure) -> Auth0Contracts3.Jobs.Errors.Reply.Get { try await self.contract.jobs.errors.get(id: self.id).body }

    public func getReply() async throws(Auth0.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Auth0Contracts3.Jobs.Errors.Reply.Get> { try await self.contract.jobs.errors.get(id: self.id) }
}
