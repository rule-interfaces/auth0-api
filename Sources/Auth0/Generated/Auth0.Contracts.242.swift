public import Auth0_Contracts_4
public import Auth0_Types_5
public import Coder
public import Email
public import JSON

extension Auth0.Path {
    public struct Users: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var users: Auth0.Path.Users { .init(contract: contract) }
}

extension Auth0.Path.Users {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        includeTotals: Bool? = nil,
        sort: String? = nil,
        connection: String? = nil,
        fields: String? = nil,
        includeFields: Bool? = nil,
        q: String? = nil,
        searchEngine: Auth0Contracts4.Users.Request.ListQuery.SearchEngine? = nil,
        primaryOrder: Bool? = nil
    ) async throws(Auth0.Failure) -> Auth0.ListUsersResponseContent {
        try await self.contract.users.list(
            Auth0Contracts4.Users.Request.ListQuery(
                page: page,
                perPage: perPage,
                includeTotals: includeTotals,
                sort: sort,
                connection: connection,
                fields: fields,
                includeFields: includeFields,
                q: q,
                searchEngine: searchEngine,
                primaryOrder: primaryOrder
            )
        )
    }

    public func create(
        connection: String,
        email: Coder::Coder.Text<Email::Email.Address>? = nil,
        phoneNumber: String? = nil,
        userMetadata: JSON? = nil,
        blocked: Bool? = nil,
        emailVerified: Bool? = nil,
        phoneVerified: Bool? = nil,
        appMetadata: JSON? = nil,
        givenName: String? = nil,
        familyName: String? = nil,
        name: String? = nil,
        nickname: String? = nil,
        picture: String? = nil,
        userId: String? = nil,
        password: String? = nil,
        verifyEmail: Bool? = nil,
        username: String? = nil,
        auth0CustomDomain: String? = nil
    ) async throws(Auth0.Failure) -> Auth0.CreateUserResponseContent {
        try await self.contract.users.create(
            Auth0Contracts4.Users.Request.CreateHeaders(auth0CustomDomain: auth0CustomDomain),
            Auth0Contracts4.Users.Request.Create(
                connection: connection,
                email: email,
                phoneNumber: phoneNumber,
                userMetadata: userMetadata,
                blocked: blocked,
                emailVerified: emailVerified,
                phoneVerified: phoneVerified,
                appMetadata: appMetadata,
                givenName: givenName,
                familyName: familyName,
                name: name,
                nickname: nickname,
                picture: picture,
                userId: userId,
                password: password,
                verifyEmail: verifyEmail,
                username: username
            )
        )
    }
}
