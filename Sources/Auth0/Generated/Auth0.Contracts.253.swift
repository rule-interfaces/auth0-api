import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_2

extension Auth0.Path.Users.Item {
    public struct Enrollments: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Users.Item {
    public var enrollments: Auth0.Path.Users.Item.Enrollments { .init(contract: contract, id: id) }
}

extension Auth0.Path.Users.Item.Enrollments {
    public func list() async throws(Auth0.Failure) -> [Auth0.UsersEnrollment] { try await self.contract.users.enrollments.list(id: self.id) }
}
