public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventGroupMemberDeletedPreviousObjectMember1: Hashable, Sendable, JSON.Coded {
        public let memberType: Auth0.EventStreamCloudEventGroupMemberDeletedPreviousObjectMember1.MemberType
        public var id: String
        public var type: String
        public var connectionId: String

        public init(id: String, type: String, connectionId: String) {
            self.id = id
            self.type = type
            self.connectionId = connectionId
            self.memberType = .connection
        }

        private init(memberType: Auth0.EventStreamCloudEventGroupMemberDeletedPreviousObjectMember1.MemberType, id: String, type: String, connectionId: String) {
            self.memberType = memberType
            self.id = id
            self.type = type
            self.connectionId = connectionId
        }
    }
}

extension Auth0.EventStreamCloudEventGroupMemberDeletedPreviousObjectMember1.MemberType {
    public var description: String { rawValue }
}

extension Auth0.EventStreamCloudEventGroupMemberDeletedPreviousObjectMember1 {
    public enum MemberType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connection
    }
}
