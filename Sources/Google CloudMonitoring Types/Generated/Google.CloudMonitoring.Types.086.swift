import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequestBasedSli: Hashable, Sendable, JSON.Coded {
        @Named("distributionCut")
        public var distributionCut: Google.CloudMonitoring.DistributionCut?
        @Named("goodTotalRatio")
        public var goodTotalRatio: Google.CloudMonitoring.TimeSeriesRatio?

        public init(distributionCut: Google.CloudMonitoring.DistributionCut? = nil, goodTotalRatio: Google.CloudMonitoring.TimeSeriesRatio? = nil) {
            self.distributionCut = distributionCut
            self.goodTotalRatio = goodTotalRatio
        }
    }
}
