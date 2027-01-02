public import Google_CloudMonitoring

extension Google.CloudMonitoring.API.Projects.NotificationChannels {
    public enum Laws {}
}

extension Google.CloudMonitoring.API.Projects.NotificationChannels.Laws {
    public static func reads(_ call: Google.CloudMonitoring.API.Projects.NotificationChannels.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.CloudMonitoring.API.Projects.NotificationChannels.router)
    }
}
