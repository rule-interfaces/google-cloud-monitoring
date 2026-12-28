import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListTimeSeriesResponse: Hashable, Sendable, JSON.Coded {
        @Named("executionErrors")
        public var executionErrors: [Google.CloudMonitoring.Status]?
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("timeSeries")
        public var timeSeries: [Google.CloudMonitoring.TimeSeries]?
        public var unit: String?
        public var unreachable: [String]?

        public init(
            executionErrors: [Google.CloudMonitoring.Status]? = nil,
            nextPageToken: String? = nil,
            timeSeries: [Google.CloudMonitoring.TimeSeries]? = nil,
            unit: String? = nil,
            unreachable: [String]? = nil
        ) {
            self.executionErrors = executionErrors
            self.nextPageToken = nextPageToken
            self.timeSeries = timeSeries
            self.unit = unit
            self.unreachable = unreachable
        }
    }
}
