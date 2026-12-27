public import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_3
public import Auth0_Types_5

extension Auth0.Path.Experimentation {
    public struct Experiments: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Experimentation {
    public var experiments: Auth0.Path.Experimentation.Experiments { .init(contract: contract) }
}

extension Auth0.Path.Experimentation.Experiments {
    public func list(
        from: String? = nil,
        take: Int64? = nil,
        status: Auth0Contracts2.Experimentation.Experiments.Request.ListQuery.Status? = nil,
        authenticationFlow: String? = nil,
        featureFlagId: String? = nil
    ) async throws(Auth0.Failure) -> Auth0.ListExperimentsResponseContent {
        try await self.contract.experimentation.experiments.list(
            Auth0Contracts2.Experimentation.Experiments.Request.ListQuery(from: from, take: take, status: status, authenticationFlow: authenticationFlow, featureFlagId: featureFlagId)
        )
    }

    public func create(
        name: String,
        featureFlagId: String,
        authenticationFlow: Auth0Contracts2.Experimentation.Experiments.Request.Create.AuthenticationFlow,
        description: String? = nil,
        defaultConfig: Auth0Contracts2.Experimentation.Experiments.Request.Create.DefaultConfig? = nil,
        allocationStrategy: Auth0Contracts2.Experimentation.Experiments.Request.Create.AllocationStrategy? = nil,
        allocations: [Auth0.AllocationRequestItem]? = nil,
        levels: [Int64]? = nil
    ) async throws(Auth0.Failure) -> Auth0.CreateExperimentResponseContent {
        try await self.contract.experimentation.experiments.create(
            Auth0Contracts2.Experimentation.Experiments.Request.Create(
                name: name,
                featureFlagId: featureFlagId,
                authenticationFlow: authenticationFlow,
                description: description,
                defaultConfig: defaultConfig,
                allocationStrategy: allocationStrategy,
                allocations: allocations,
                levels: levels
            )
        )
    }
}
