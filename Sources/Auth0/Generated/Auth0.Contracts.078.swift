public import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_5
public import JSON

extension Auth0.Path {
    public struct DeviceCredentials: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var deviceCredentials: Auth0.Path.DeviceCredentials { .init(contract: contract) }
}

extension Auth0.Path.DeviceCredentials {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        includeTotals: Bool? = nil,
        fields: String? = nil,
        includeFields: Bool? = nil,
        userId: String? = nil,
        clientId: String? = nil,
        type: Auth0Contracts2.DeviceCredentials.Request.ListQuery.TypeValue? = nil
    ) async throws(Auth0.Failure) -> Auth0.ListDeviceCredentialsResponseContent {
        try await self.contract.deviceCredentials.list(
            Auth0Contracts2.DeviceCredentials.Request.ListQuery(
                page: page,
                perPage: perPage,
                includeTotals: includeTotals,
                fields: fields,
                includeFields: includeFields,
                userId: userId,
                clientId: clientId,
                type: type
            )
        )
    }

    public func create(
        deviceName: String,
        value: String,
        deviceId: String,
        clientId: String? = nil,
        additional: [String: JSON] = [:]
    ) async throws(Auth0.Failure) -> Auth0.CreatePublicKeyDeviceCredentialResponseContent {
        try await self.contract.deviceCredentials.create(
            Auth0Contracts2.DeviceCredentials.Request.Create(deviceName: deviceName, value: value, deviceId: deviceId, clientId: clientId, additional: additional)
        )
    }
}
