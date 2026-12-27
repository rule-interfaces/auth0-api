public import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_2
public import Auth0_Types_4
public import Auth0_Types_6
public import JSON

extension Auth0.Path.Forms {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Forms {
    public func callAsFunction(_ id: String) -> Auth0.Path.Forms.Item { .init(contract: contract, id: id) }
}

extension Auth0.Path.Forms.Item {
    public func get(hydrate: [Auth0Contracts2.Forms.Request.GetQuery.Hydrate]? = nil) async throws(Auth0.Failure) -> Auth0.GetFormResponseContent {
        try await self.contract.forms.get(id: self.id, Auth0Contracts2.Forms.Request.GetQuery(hydrate: hydrate))
    }

    public func update(
        name: String? = nil,
        messages: Auth0.FormMessages? = nil,
        languages: Auth0.FormLanguages? = nil,
        translations: [String: JSON]? = nil,
        nodes: [Auth0.FormNode]? = nil,
        start: Auth0.FormStartNode? = nil,
        ending: Auth0.FormEndingNode? = nil,
        style: Auth0.FormStyle? = nil
    ) async throws(Auth0.Failure) -> Auth0.UpdateFormResponseContent {
        try await self.contract.forms.update(
            id: self.id,
            Auth0Contracts2.Forms.Request.Update(name: name, messages: messages, languages: languages, translations: translations, nodes: nodes, start: start, ending: ending, style: style)
        )
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.forms.delete(id: self.id) }
}
