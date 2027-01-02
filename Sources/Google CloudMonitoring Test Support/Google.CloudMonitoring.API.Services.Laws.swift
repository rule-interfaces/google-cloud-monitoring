public import Google_CloudMonitoring

extension Google.CloudMonitoring.API.Services {
    public enum Laws {}
}

extension Google.CloudMonitoring.API.Services.Laws {
    public static func reads(_ call: Google.CloudMonitoring.API.Services.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.CloudMonitoring.API.Services.router)
    }
}
