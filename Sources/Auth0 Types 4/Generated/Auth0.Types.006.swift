public import Auth0_Types_1
public import Auth0_Types_2
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttackProtectionCaptchaPolicy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var priority: Int64
        public var match: Auth0.AttackProtectionCaptchaPolicyMatch
        public var action: Auth0.AttackProtectionCaptchaPolicyAction
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?

        public init(
            id: String,
            name: String,
            priority: Int64,
            match: Auth0.AttackProtectionCaptchaPolicyMatch,
            action: Auth0.AttackProtectionCaptchaPolicyAction,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil
        ) {
            self.id = id
            self.name = name
            self.priority = priority
            self.match = match
            self.action = action
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
        }
    }
}
