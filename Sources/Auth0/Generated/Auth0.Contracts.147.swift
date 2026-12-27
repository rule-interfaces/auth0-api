public import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_3

extension Auth0.Path.Jobs {
    public struct UsersExports: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Jobs {
    public var usersExports: Auth0.Path.Jobs.UsersExports { .init(contract: contract) }
}

extension Auth0.Path.Jobs.UsersExports {
    public func create(
        connectionId: String? = nil,
        format: Auth0Contracts3.Jobs.UsersExports.Request.Create.Format? = nil,
        limit: Int64? = nil,
        fields: [Auth0.CreateExportUsersFields]? = nil
    ) async throws(Auth0.Failure) -> Auth0.CreateExportUsersResponseContent {
        try await self.contract.jobs.usersExports.create(Auth0Contracts3.Jobs.UsersExports.Request.Create(connectionId: connectionId, format: format, limit: limit, fields: fields))
    }
}
