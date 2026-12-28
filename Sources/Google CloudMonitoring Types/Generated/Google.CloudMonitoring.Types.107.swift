import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricRange: Hashable, Sendable, JSON.Coded {
        public var range: Google.CloudMonitoring.ValueRange?
        @Named("timeSeries")
        public var timeSeries: String?

        public init(range: Google.CloudMonitoring.ValueRange? = nil, timeSeries: String? = nil) {
            self.range = range
            self.timeSeries = timeSeries
        }
    }
}
