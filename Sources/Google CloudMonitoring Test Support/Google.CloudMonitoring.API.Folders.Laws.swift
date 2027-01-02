public import Google_CloudMonitoring

extension Google.CloudMonitoring.API.Folders {
    public enum Laws {}
}

extension Google.CloudMonitoring.API.Folders.Laws {
    public static func reads(_ call: Google.CloudMonitoring.API.Folders.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.CloudMonitoring.API.Folders.router)
    }
}
