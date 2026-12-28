public import Coder
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricAbsence: Hashable, Sendable, JSON.Coded {
        public var aggregations: [Google.CloudMonitoring.Aggregation]?
        public var duration: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        public var filter: String?
        public var trigger: Google.CloudMonitoring.Trigger?

        public init(
            aggregations: [Google.CloudMonitoring.Aggregation]? = nil,
            duration: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            filter: String? = nil,
            trigger: Google.CloudMonitoring.Trigger? = nil
        ) {
            self.aggregations = aggregations
            self.duration = duration
            self.filter = filter
            self.trigger = trigger
        }
    }
}
