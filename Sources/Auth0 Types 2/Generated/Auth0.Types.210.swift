public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    public enum FlowActionMailjetSendEmailParams: Hashable, Sendable, JSON.Coded {
        indirect case content(Auth0.FlowActionMailjetSendEmailParams.Content)
        indirect case templateId(Auth0.FlowActionMailjetSendEmailParams.TemplateId)
        case other(JSON)
    }
}

extension Auth0.FlowActionMailjetSendEmailParams {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Auth0.has(json, ["content"]) { return .content(try Auth0.FlowActionMailjetSendEmailParams.Content.coder.parse(json: json)) }
                if json.isObject && Auth0.has(json, ["template_id"]) { return .templateId(try Auth0.FlowActionMailjetSendEmailParams.TemplateId.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .content(let value): try Auth0.FlowActionMailjetSendEmailParams.Content.coder.json(value)
                case .templateId(let value): try Auth0.FlowActionMailjetSendEmailParams.TemplateId.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Auth0.FlowActionMailjetSendEmailParams {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Content: Hashable, Sendable, JSON.Coded {
        public var content: String
        @Rest
        public var additional: [String: JSON]

        public init(content: String, additional: [String: JSON] = [:]) {
            self.content = content
            self.additional = additional
        }
    }
}

extension Auth0.FlowActionMailjetSendEmailParams {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateId: Hashable, Sendable, JSON.Coded {
        public var templateId: Int64
        public var variables: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(templateId: Int64, variables: JSON? = nil, additional: [String: JSON] = [:]) {
            self.templateId = templateId
            self.variables = variables
            self.additional = additional
        }
    }
}
