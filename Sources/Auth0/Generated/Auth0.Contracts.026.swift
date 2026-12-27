public import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_2

extension Auth0.Path.AttackProtection {
    public struct BruteForceProtection: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.AttackProtection {
    public var bruteForceProtection: Auth0.Path.AttackProtection.BruteForceProtection { .init(contract: contract) }
}

extension Auth0.Path.AttackProtection.BruteForceProtection {
    public func get() async throws(Auth0.Failure) -> Auth0.GetBruteForceSettingsResponseContent { try await self.contract.attackProtection.bruteForceProtection.get() }

    public func update(
        enabled: Bool? = nil,
        shields: [Auth0Contracts1.AttackProtection.BruteForceProtection.Request.Update.Shields]? = nil,
        allowlist: [Auth0Contracts1.AttackProtection.BruteForceProtection.Request.Update.Allowlist]? = nil,
        mode: Auth0Contracts1.AttackProtection.BruteForceProtection.Request.Update.Mode? = nil,
        maxAttempts: Int64? = nil,
        formSubmissionMode: Auth0Contracts1.AttackProtection.BruteForceProtection.Request.Update.FormSubmissionMode? = nil
    ) async throws(Auth0.Failure) -> Auth0.UpdateBruteForceSettingsResponseContent {
        try await self.contract.attackProtection.bruteForceProtection.update(
            Auth0Contracts1.AttackProtection.BruteForceProtection.Request.Update(
                enabled: enabled,
                shields: shields,
                allowlist: allowlist,
                mode: mode,
                maxAttempts: maxAttempts,
                formSubmissionMode: formSubmissionMode
            )
        )
    }
}
