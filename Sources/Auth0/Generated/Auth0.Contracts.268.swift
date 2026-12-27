import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_5

extension Auth0.Path {
    public struct UsersByEmail: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var usersByEmail: Auth0.Path.UsersByEmail { .init(contract: contract) }
}

extension Auth0.Path.UsersByEmail {
    public func list(email: String, fields: String? = nil, includeFields: Bool? = nil) async throws(Auth0.Failure) -> [Auth0.UserResponseSchema] {
        try await self.contract.usersByEmail.list(Auth0Contracts4.UsersByEmail.Request.ListQuery(email: email, fields: fields, includeFields: includeFields))
    }
}
