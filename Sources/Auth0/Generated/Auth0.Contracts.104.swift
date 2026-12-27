public import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_2
public import Auth0_Types_4
public import Auth0_Types_5
public import Auth0_Types_6
public import JSON

extension Auth0.Path {
    public struct Forms: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var forms: Auth0.Path.Forms { .init(contract: contract) }
}

extension Auth0.Path.Forms {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        includeTotals: Bool? = nil,
        hydrate: [Auth0Contracts2.Forms.Request.ListQuery.Hydrate]? = nil
    ) async throws(Auth0.Failure) -> Auth0.ListFormsResponseContent {
        try await self.contract.forms.list(Auth0Contracts2.Forms.Request.ListQuery(page: page, perPage: perPage, includeTotals: includeTotals, hydrate: hydrate))
    }

    public func create(
        name: String,
        messages: Auth0.FormMessages? = nil,
        languages: Auth0.FormLanguages? = nil,
        translations: [String: JSON]? = nil,
        nodes: [Auth0.FormNode]? = nil,
        start: Auth0.FormStartNode? = nil,
        ending: Auth0.FormEndingNode? = nil,
        style: Auth0.FormStyle? = nil
    ) async throws(Auth0.Failure) -> Auth0.CreateFormResponseContent {
        try await self.contract.forms.create(
            Auth0Contracts2.Forms.Request.Create(name: name, messages: messages, languages: languages, translations: translations, nodes: nodes, start: start, ending: ending, style: style)
        )
    }
}
