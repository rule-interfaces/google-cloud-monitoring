public import Google_CloudMonitoring

extension Google.CloudMonitoring.API.Projects.Groups.Members {
    public enum Laws {}
}

extension Google.CloudMonitoring.API.Projects.Groups.Members.Laws {
    public static func reads(_ call: Google.CloudMonitoring.API.Projects.Groups.Members.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.CloudMonitoring.API.Projects.Groups.Members.router)
    }
}
