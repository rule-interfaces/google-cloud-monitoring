import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListUptimeCheckConfigsResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("totalSize")
        public var totalSize: Int32?
        @Named("uptimeCheckConfigs")
        public var uptimeCheckConfigs: [Google.CloudMonitoring.UptimeCheckConfig]?

        public init(nextPageToken: String? = nil, totalSize: Int32? = nil, uptimeCheckConfigs: [Google.CloudMonitoring.UptimeCheckConfig]? = nil) {
            self.nextPageToken = nextPageToken
            self.totalSize = totalSize
            self.uptimeCheckConfigs = uptimeCheckConfigs
        }
    }
}
