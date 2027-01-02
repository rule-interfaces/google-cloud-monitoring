public import Google_CloudMonitoring

extension Google.CloudMonitoring.API.Projects.TimeSeries {
    public enum Laws {}
}

extension Google.CloudMonitoring.API.Projects.TimeSeries.Laws {
    public static func reads(_ call: Google.CloudMonitoring.API.Projects.TimeSeries.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.CloudMonitoring.API.Projects.TimeSeries.router)
    }
}
