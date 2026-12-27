public import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_2

extension Auth0.Path.Guardian.Factors.Phone {
    public struct MessageTypes: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Guardian.Factors.Phone {
    public var messageTypes: Auth0.Path.Guardian.Factors.Phone.MessageTypes { .init(contract: contract) }
}

extension Auth0.Path.Guardian.Factors.Phone.MessageTypes {
    public func get() async throws(Auth0.Failure) -> Auth0.GetGuardianFactorPhoneMessageTypesResponseContent { try await self.contract.guardian.factors.phone.messageTypes.get() }

    public func replace(
        messageTypes: [Auth0Contracts2.Guardian.Factors.Phone.MessageTypes.Request.Replace.MessageTypes]
    ) async throws(Auth0.Failure) -> Auth0.SetGuardianFactorPhoneMessageTypesResponseContent {
        try await self.contract.guardian.factors.phone.messageTypes.replace(Auth0Contracts2.Guardian.Factors.Phone.MessageTypes.Request.Replace(messageTypes: messageTypes))
    }
}
