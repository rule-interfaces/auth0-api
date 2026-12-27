public import Auth0_Types_1
public import Auth0_Types_4
import Coder_Macros
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MdlPresentationRequest: Hashable, Sendable, JSON.Coded {
        @Named("org.iso.18013.5.1.mDL")
        public var orgIso1801351MDl: Auth0.MdlPresentationRequestProperties

        public init(orgIso1801351MDl: Auth0.MdlPresentationRequestProperties) {
            self.orgIso1801351MDl = orgIso1801351MDl
        }
    }
}
