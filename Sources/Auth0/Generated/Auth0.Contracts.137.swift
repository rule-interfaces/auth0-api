import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_2

extension Auth0.Path.Guardian.Factors.Sms.Providers {
    public struct Twilio: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Guardian.Factors.Sms.Providers {
    public var twilio: Auth0.Path.Guardian.Factors.Sms.Providers.Twilio { .init(contract: contract) }
}

extension Auth0.Path.Guardian.Factors.Sms.Providers.Twilio {
    public func get() async throws(Auth0.Failure) -> Auth0.GetGuardianFactorsProviderSmsTwilioResponseContent { try await self.contract.guardian.factors.sms.providers.twilio.get() }

    public func replace(
        from: String? = nil,
        messagingServiceSid: String? = nil,
        authToken: String? = nil,
        sid: String? = nil
    ) async throws(Auth0.Failure) -> Auth0.SetGuardianFactorsProviderSmsTwilioResponseContent {
        try await self.contract.guardian.factors.sms.providers.twilio.replace(
            Auth0Contracts2.Guardian.Factors.Sms.Providers.Twilio.Request.Replace(from: from, messagingServiceSid: messagingServiceSid, authToken: authToken, sid: sid)
        )
    }
}
