public import Google_CloudMonitoring

extension Google.CloudMonitoring.API.Services.ServiceLevelObjectives {
    public enum Laws {}
}

extension Google.CloudMonitoring.API.Services.ServiceLevelObjectives.Laws {
    public static func reads(_ call: Google.CloudMonitoring.API.Services.ServiceLevelObjectives.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.CloudMonitoring.API.Services.ServiceLevelObjectives.router)
    }
}
