import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListUptimeCheckIpsResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("uptimeCheckIps")
        public var uptimeCheckIps: [Google.CloudMonitoring.UptimeCheckIp]?

        public init(nextPageToken: String? = nil, uptimeCheckIps: [Google.CloudMonitoring.UptimeCheckIp]? = nil) {
            self.nextPageToken = nextPageToken
            self.uptimeCheckIps = uptimeCheckIps
        }
    }
}
