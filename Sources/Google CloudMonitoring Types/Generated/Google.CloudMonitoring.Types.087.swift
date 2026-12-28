public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WindowsBasedSli: Hashable, Sendable, JSON.Coded {
        @Named("goodBadMetricFilter")
        public var goodBadMetricFilter: String?
        @Named("goodTotalRatioThreshold")
        public var goodTotalRatioThreshold: Google.CloudMonitoring.PerformanceThreshold?
        @Named("metricMeanInRange")
        public var metricMeanInRange: Google.CloudMonitoring.MetricRange?
        @Named("metricSumInRange")
        public var metricSumInRange: Google.CloudMonitoring.MetricRange?
        @Named("windowPeriod")
        public var windowPeriod: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?

        public init(
            goodBadMetricFilter: String? = nil,
            goodTotalRatioThreshold: Google.CloudMonitoring.PerformanceThreshold? = nil,
            metricMeanInRange: Google.CloudMonitoring.MetricRange? = nil,
            metricSumInRange: Google.CloudMonitoring.MetricRange? = nil,
            windowPeriod: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil
        ) {
            self.goodBadMetricFilter = goodBadMetricFilter
            self.goodTotalRatioThreshold = goodTotalRatioThreshold
            self.metricMeanInRange = metricMeanInRange
            self.metricSumInRange = metricSumInRange
            self.windowPeriod = windowPeriod
        }
    }
}
