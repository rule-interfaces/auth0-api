public import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_4

extension Auth0.Path.Experimentation.Experiments {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Experimentation.Experiments {
    public func callAsFunction(_ id: String) -> Auth0.Path.Experimentation.Experiments.Item { .init(contract: contract, id: id) }
}

extension Auth0.Path.Experimentation.Experiments.Item {
    public func get() async throws(Auth0.Failure) -> Auth0.GetExperimentResponseContent { try await self.contract.experimentation.experiments.get(id: self.id) }

    public func update(
        name: String? = nil,
        description: String? = nil,
        authenticationFlow: Auth0Contracts2.Experimentation.Experiments.Request.Update.AuthenticationFlow? = nil,
        allocations: [Auth0.AllocationRequestItem]? = nil,
        defaultConfig: Auth0Contracts2.Experimentation.Experiments.Request.Update.DefaultConfig? = nil,
        levels: [Int64]? = nil,
        status: Auth0Contracts2.Experimentation.Experiments.Request.Update.Status? = nil
    ) async throws(Auth0.Failure) -> Auth0.UpdateExperimentResponseContent {
        try await self.contract.experimentation.experiments.update(
            id: self.id,
            Auth0Contracts2.Experimentation.Experiments.Request.Update(
                name: name,
                description: description,
                authenticationFlow: authenticationFlow,
                allocations: allocations,
                defaultConfig: defaultConfig,
                levels: levels,
                status: status
            )
        )
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.experimentation.experiments.delete(id: self.id) }

    public func advanceRamp(targetLevel: Int64) async throws(Auth0.Failure) -> Auth0.AdvanceRampResponseContent {
        try await self.contract.experimentation.experiments.advanceRamp(id: self.id, Auth0Contracts2.Experimentation.Experiments.Request.AdvanceRamp(targetLevel: targetLevel))
    }

    public func validate() async throws(Auth0.Failure) -> Auth0.ValidateExperimentResponseContent { try await self.contract.experimentation.experiments.validate(id: self.id) }
}
