public import Google_CloudMonitoring

extension Google.CloudMonitoring.API.Projects.MetricDescriptors {
    public enum Laws {}
}

extension Google.CloudMonitoring.API.Projects.MetricDescriptors.Laws {
    public static func reads(_ call: Google.CloudMonitoring.API.Projects.MetricDescriptors.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.CloudMonitoring.API.Projects.MetricDescriptors.router)
    }
}
