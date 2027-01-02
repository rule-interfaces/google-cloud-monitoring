public import Google_CloudMonitoring

extension Google.CloudMonitoring.API.UptimeCheckIps {
    public enum Laws {}
}

extension Google.CloudMonitoring.API.UptimeCheckIps.Laws {
    public static func reads(_ call: Google.CloudMonitoring.API.UptimeCheckIps.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.CloudMonitoring.API.UptimeCheckIps.router)
    }
}
