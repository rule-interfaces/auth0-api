public import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_5
public import Auth0_Types_6

extension Auth0.Path.Prompts {
    public struct Rendering: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Prompts {
    public var rendering: Auth0.Path.Prompts.Rendering { .init(contract: contract) }
}

extension Auth0.Path.Prompts.Rendering {
    public func list(
        fields: String? = nil,
        includeFields: Bool? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        includeTotals: Bool? = nil,
        prompt: String? = nil,
        screen: String? = nil,
        renderingMode: Auth0Contracts3.Prompts.Rendering.Request.ListQuery.RenderingMode? = nil
    ) async throws(Auth0.Failure) -> Auth0.ListAculsResponseContent {
        try await self.contract.prompts.rendering.list(
            Auth0Contracts3.Prompts.Rendering.Request.ListQuery(
                fields: fields,
                includeFields: includeFields,
                page: page,
                perPage: perPage,
                includeTotals: includeTotals,
                prompt: prompt,
                screen: screen,
                renderingMode: renderingMode
            )
        )
    }

    public func update(configs: [Auth0Contracts3.Prompts.Rendering.Request.Update.Configs]) async throws(Auth0.Failure) -> Auth0.BulkUpdateAculResponseContent {
        try await self.contract.prompts.rendering.update(Auth0Contracts3.Prompts.Rendering.Request.Update(configs: configs))
    }
}
