public import Auth0

extension Auth0.API {
    public enum Laws {}
}

extension Auth0.API.Laws {
    public static func reads(_ call: Auth0.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Auth0.API.router)
    }
}
