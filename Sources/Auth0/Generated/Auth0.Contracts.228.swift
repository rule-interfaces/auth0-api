import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_2

extension Auth0.Path {
    public struct SupplementalSignals: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var supplementalSignals: Auth0.Path.SupplementalSignals { .init(contract: contract) }
}

extension Auth0.Path.SupplementalSignals {
    public func get() async throws(Auth0.Failure) -> Auth0.GetSupplementalSignalsResponseContent { try await self.contract.supplementalSignals.get() }

    public func update(akamaiEnabled: Bool) async throws(Auth0.Failure) -> Auth0.PatchSupplementalSignalsResponseContent {
        try await self.contract.supplementalSignals.update(Auth0Contracts4.SupplementalSignals.Request.Update(akamaiEnabled: akamaiEnabled))
    }
}
