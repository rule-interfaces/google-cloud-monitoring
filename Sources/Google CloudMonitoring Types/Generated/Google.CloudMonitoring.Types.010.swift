import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAlertsResponse: Hashable, Sendable, JSON.Coded {
        public var alerts: [Google.CloudMonitoring.Alert]?
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("totalSize")
        public var totalSize: Int32?

        public init(alerts: [Google.CloudMonitoring.Alert]? = nil, nextPageToken: String? = nil, totalSize: Int32? = nil) {
            self.alerts = alerts
            self.nextPageToken = nextPageToken
            self.totalSize = totalSize
        }
    }
}
