import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DistributionCut: Hashable, Sendable, JSON.Coded {
        @Named("distributionFilter")
        public var distributionFilter: String?
        public var range: Google.CloudMonitoring.ValueRange?

        public init(distributionFilter: String? = nil, range: Google.CloudMonitoring.ValueRange? = nil) {
            self.distributionFilter = distributionFilter
            self.range = range
        }
    }
}
