public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventGroupMemberDeletedPreviousObjectMember0: Hashable, Sendable, JSON.Coded {
        public let memberType: Auth0.EventStreamCloudEventGroupMemberDeletedPreviousObjectMember0.MemberType
        public var id: String

        public init(id: String) {
            self.id = id
            self.memberType = .user
        }

        private init(memberType: Auth0.EventStreamCloudEventGroupMemberDeletedPreviousObjectMember0.MemberType, id: String) {
            self.memberType = memberType
            self.id = id
        }
    }
}

extension Auth0.EventStreamCloudEventGroupMemberDeletedPreviousObjectMember0.MemberType {
    public var description: String { rawValue }
}

extension Auth0.EventStreamCloudEventGroupMemberDeletedPreviousObjectMember0 {
    public enum MemberType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}
