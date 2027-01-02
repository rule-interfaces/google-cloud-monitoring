public import Google_CloudMonitoring

extension Google.CloudMonitoring.API.Organizations {
    public enum Laws {}
}

extension Google.CloudMonitoring.API.Organizations.Laws {
    public static func reads(_ call: Google.CloudMonitoring.API.Organizations.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.CloudMonitoring.API.Organizations.router)
    }
}
