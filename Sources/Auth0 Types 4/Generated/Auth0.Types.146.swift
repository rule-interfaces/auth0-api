public import Auth0_Types_1
public import Auth0_Types_2
import Coder_Macros
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MdlPresentationRequestProperties: Hashable, Sendable, JSON.Coded {
        @Named("org.iso.18013.5.1")
        public var orgIso1801351: Auth0.MdlPresentationProperties

        public init(orgIso1801351: Auth0.MdlPresentationProperties) {
            self.orgIso1801351 = orgIso1801351
        }
    }
}
