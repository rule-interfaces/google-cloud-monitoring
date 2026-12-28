import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryTimeSeriesResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("partialErrors")
        public var partialErrors: [Google.CloudMonitoring.Status]?
        @Named("timeSeriesData")
        public var timeSeriesData: [Google.CloudMonitoring.TimeSeriesData]?
        @Named("timeSeriesDescriptor")
        public var timeSeriesDescriptor: Google.CloudMonitoring.TimeSeriesDescriptor?

        public init(
            nextPageToken: String? = nil,
            partialErrors: [Google.CloudMonitoring.Status]? = nil,
            timeSeriesData: [Google.CloudMonitoring.TimeSeriesData]? = nil,
            timeSeriesDescriptor: Google.CloudMonitoring.TimeSeriesDescriptor? = nil
        ) {
            self.nextPageToken = nextPageToken
            self.partialErrors = partialErrors
            self.timeSeriesData = timeSeriesData
            self.timeSeriesDescriptor = timeSeriesDescriptor
        }
    }
}
