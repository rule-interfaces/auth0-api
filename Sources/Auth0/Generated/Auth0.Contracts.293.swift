public import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_4
public import Auth0_Types_6

extension Auth0.Path.PromptsStep.ScreenStep {
    public struct Rendering: Sendable {
        package let contract: Auth0Contracts.API
        package let prompt: String
        package let screen: String
    }
}

extension Auth0.Path.PromptsStep.ScreenStep {
    public var rendering: Auth0.Path.PromptsStep.ScreenStep.Rendering { .init(contract: contract, prompt: prompt, screen: screen) }
}

extension Auth0.Path.PromptsStep.ScreenStep.Rendering {
    public func get() async throws(Auth0.Failure) -> Auth0.GetAculResponseContent { try await self.contract.prompts.screen.rendering.get(prompt: self.prompt, screen: self.screen) }

    public func update(
        renderingMode: Auth0Contracts3.Prompts.Screen.Rendering.Request.Update.RenderingMode? = nil,
        contextConfiguration: [Auth0.AculContextConfigurationItem]? = nil,
        defaultHeadTagsDisabled: Bool? = nil,
        usePageTemplate: Bool? = nil,
        headTags: [Auth0.AculHeadTag]? = nil,
        filters: Auth0.AculFilters? = nil
    ) async throws(Auth0.Failure) -> Auth0.UpdateAculResponseContent {
        try await self.contract.prompts.screen.rendering.update(
            prompt: self.prompt,
            screen: self.screen,
            Auth0Contracts3.Prompts.Screen.Rendering.Request.Update(
                renderingMode: renderingMode,
                contextConfiguration: contextConfiguration,
                defaultHeadTagsDisabled: defaultHeadTagsDisabled,
                usePageTemplate: usePageTemplate,
                headTags: headTags,
                filters: filters
            )
        )
    }
}
