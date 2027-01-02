public import Google_CloudMonitoring

extension Google.CloudMonitoring.API.Projects.Groups {
    public enum Laws {}
}

extension Google.CloudMonitoring.API.Projects.Groups.Laws {
    public static func reads(_ call: Google.CloudMonitoring.API.Projects.Groups.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.CloudMonitoring.API.Projects.Groups.router)
    }
}
