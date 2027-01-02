public import Google_CloudMonitoring

extension Google.CloudMonitoring.API.Projects.Alerts {
    public enum Laws {}
}

extension Google.CloudMonitoring.API.Projects.Alerts.Laws {
    public static func reads(_ call: Google.CloudMonitoring.API.Projects.Alerts.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.CloudMonitoring.API.Projects.Alerts.router)
    }
}
