public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionPipedriveAddDealParams: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var title: String
        public var value: String?
        public var userId: Auth0.FlowActionPipedriveAddDealParamsUserId?
        public var personId: Auth0.FlowActionPipedriveAddDealParamsPersonId?
        public var organizationId: Auth0.FlowActionPipedriveAddDealParamsOrganizationId?
        public var stageId: Auth0.FlowActionPipedriveAddDealParamsStageId?
        public var fields: JSON?

        public init(
            connectionId: String,
            title: String,
            value: String? = nil,
            userId: Auth0.FlowActionPipedriveAddDealParamsUserId? = nil,
            personId: Auth0.FlowActionPipedriveAddDealParamsPersonId? = nil,
            organizationId: Auth0.FlowActionPipedriveAddDealParamsOrganizationId? = nil,
            stageId: Auth0.FlowActionPipedriveAddDealParamsStageId? = nil,
            fields: JSON? = nil
        ) {
            self.connectionId = connectionId
            self.title = title
            self.value = value
            self.userId = userId
            self.personId = personId
            self.organizationId = organizationId
            self.stageId = stageId
            self.fields = fields
        }
    }
}
