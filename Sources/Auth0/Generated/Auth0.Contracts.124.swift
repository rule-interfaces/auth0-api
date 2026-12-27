import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_2

extension Auth0.Path.Guardian.Factors.Phone.Providers {
    public struct Twilio: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Guardian.Factors.Phone.Providers {
    public var twilio: Auth0.Path.Guardian.Factors.Phone.Providers.Twilio { .init(contract: contract) }
}

extension Auth0.Path.Guardian.Factors.Phone.Providers.Twilio {
    public func get() async throws(Auth0.Failure) -> Auth0.GetGuardianFactorsProviderPhoneTwilioResponseContent { try await self.contract.guardian.factors.phone.providers.twilio.get() }

    public func replace(
        from: String? = nil,
        messagingServiceSid: String? = nil,
        authToken: String? = nil,
        sid: String? = nil
    ) async throws(Auth0.Failure) -> Auth0.SetGuardianFactorsProviderPhoneTwilioResponseContent {
        try await self.contract.guardian.factors.phone.providers.twilio.replace(
            Auth0Contracts2.Guardian.Factors.Phone.Providers.Twilio.Request.Replace(from: from, messagingServiceSid: messagingServiceSid, authToken: authToken, sid: sid)
        )
    }
}
