public import Google_CloudMonitoring

extension Google.CloudMonitoring.API.Organizations.TimeSeries {
    public enum Laws {}
}

extension Google.CloudMonitoring.API.Organizations.TimeSeries.Laws {
    public static func reads(_ call: Google.CloudMonitoring.API.Organizations.TimeSeries.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.CloudMonitoring.API.Organizations.TimeSeries.router)
    }
}
