public import Google_CloudMonitoring

extension Google.CloudMonitoring.API {
    public enum Laws {}
}

extension Google.CloudMonitoring.API.Laws {
    public static func reads(_ call: Google.CloudMonitoring.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.CloudMonitoring.API.router)
    }
}
