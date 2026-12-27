public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_4
public import Auth0_Types_6
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateFormResponseContent: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var messages: Auth0.FormMessages?
        public var languages: Auth0.FormLanguages?
        public var translations: [String: JSON]?
        public var nodes: [Auth0.FormNode]?
        public var start: Auth0.FormStartNode?
        public var ending: Auth0.FormEndingNode?
        public var style: Auth0.FormStyle?
        public var embeddedAt: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var submittedAt: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(
            id: String,
            name: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            messages: Auth0.FormMessages? = nil,
            languages: Auth0.FormLanguages? = nil,
            translations: [String: JSON]? = nil,
            nodes: [Auth0.FormNode]? = nil,
            start: Auth0.FormStartNode? = nil,
            ending: Auth0.FormEndingNode? = nil,
            style: Auth0.FormStyle? = nil,
            embeddedAt: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            submittedAt: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
        ) {
            self.id = id
            self.name = name
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.messages = messages
            self.languages = languages
            self.translations = translations
            self.nodes = nodes
            self.start = start
            self.ending = ending
            self.style = style
            self.embeddedAt = embeddedAt
            self.submittedAt = submittedAt
        }
    }
}
