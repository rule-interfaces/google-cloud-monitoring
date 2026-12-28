import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeSeriesRatio: Hashable, Sendable, JSON.Coded {
        @Named("badServiceFilter")
        public var badServiceFilter: String?
        @Named("goodServiceFilter")
        public var goodServiceFilter: String?
        @Named("totalServiceFilter")
        public var totalServiceFilter: String?

        public init(badServiceFilter: String? = nil, goodServiceFilter: String? = nil, totalServiceFilter: String? = nil) {
            self.badServiceFilter = badServiceFilter
            self.goodServiceFilter = goodServiceFilter
            self.totalServiceFilter = totalServiceFilter
        }
    }
}
