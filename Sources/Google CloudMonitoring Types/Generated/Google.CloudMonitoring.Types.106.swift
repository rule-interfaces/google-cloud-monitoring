import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PerformanceThreshold: Hashable, Sendable, JSON.Coded {
        @Named("basicSliPerformance")
        public var basicSliPerformance: Google.CloudMonitoring.BasicSli?
        public var performance: Google.CloudMonitoring.RequestBasedSli?
        public var threshold: Double?

        public init(basicSliPerformance: Google.CloudMonitoring.BasicSli? = nil, performance: Google.CloudMonitoring.RequestBasedSli? = nil, threshold: Double? = nil) {
            self.basicSliPerformance = basicSliPerformance
            self.performance = performance
            self.threshold = threshold
        }
    }
}
