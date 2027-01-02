public import Google_CloudMonitoring

extension Google.CloudMonitoring.API.Projects.NotificationChannelDescriptors {
    public enum Laws {}
}

extension Google.CloudMonitoring.API.Projects.NotificationChannelDescriptors.Laws {
    public static func reads(_ call: Google.CloudMonitoring.API.Projects.NotificationChannelDescriptors.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.CloudMonitoring.API.Projects.NotificationChannelDescriptors.router)
    }
}
