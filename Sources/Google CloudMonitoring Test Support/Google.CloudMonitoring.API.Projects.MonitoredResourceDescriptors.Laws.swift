public import Google_CloudMonitoring

extension Google.CloudMonitoring.API.Projects.MonitoredResourceDescriptors {
    public enum Laws {}
}

extension Google.CloudMonitoring.API.Projects.MonitoredResourceDescriptors.Laws {
    public static func reads(_ call: Google.CloudMonitoring.API.Projects.MonitoredResourceDescriptors.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.CloudMonitoring.API.Projects.MonitoredResourceDescriptors.router)
    }
}
