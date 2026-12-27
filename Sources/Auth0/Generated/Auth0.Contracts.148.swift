import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_1

extension Auth0.Path.Jobs {
    public struct UsersImports: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Jobs {
    public var usersImports: Auth0.Path.Jobs.UsersImports { .init(contract: contract) }
}

extension Auth0.Path.Jobs.UsersImports {
    public func create(
        users: String,
        connectionId: String,
        upsert: Bool? = nil,
        externalId: String? = nil,
        sendCompletionEmail: Bool? = nil,
        additional: [String: String] = [:]
    ) async throws(Auth0.Failure) -> Auth0.CreateImportUsersResponseContent {
        try await self.contract.jobs.usersImports.create(
            Auth0Contracts3.Jobs.UsersImports.Request.Create(
                users: users,
                connectionId: connectionId,
                upsert: upsert,
                externalId: externalId,
                sendCompletionEmail: sendCompletionEmail,
                additional: additional
            )
        )
    }
}
