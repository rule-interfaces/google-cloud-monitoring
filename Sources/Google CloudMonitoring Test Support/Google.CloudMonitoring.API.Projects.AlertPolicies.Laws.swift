public import Google_CloudMonitoring

extension Google.CloudMonitoring.API.Projects.AlertPolicies {
    public enum Laws {}
}

extension Google.CloudMonitoring.API.Projects.AlertPolicies.Laws {
    public static func reads(_ call: Google.CloudMonitoring.API.Projects.AlertPolicies.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.CloudMonitoring.API.Projects.AlertPolicies.router)
    }
}
