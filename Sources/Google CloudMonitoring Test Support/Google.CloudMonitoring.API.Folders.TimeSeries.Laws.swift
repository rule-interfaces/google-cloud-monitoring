public import Google_CloudMonitoring

extension Google.CloudMonitoring.API.Folders.TimeSeries {
    public enum Laws {}
}

extension Google.CloudMonitoring.API.Folders.TimeSeries.Laws {
    public static func reads(_ call: Google.CloudMonitoring.API.Folders.TimeSeries.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.CloudMonitoring.API.Folders.TimeSeries.router)
    }
}
