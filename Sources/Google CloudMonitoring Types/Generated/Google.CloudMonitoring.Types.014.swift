import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListMetricDescriptorsResponse: Hashable, Sendable, JSON.Coded {
        @Named("metricDescriptors")
        public var metricDescriptors: [Google.CloudMonitoring.MetricDescriptor]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(metricDescriptors: [Google.CloudMonitoring.MetricDescriptor]? = nil, nextPageToken: String? = nil) {
            self.metricDescriptors = metricDescriptors
            self.nextPageToken = nextPageToken
        }
    }
}
