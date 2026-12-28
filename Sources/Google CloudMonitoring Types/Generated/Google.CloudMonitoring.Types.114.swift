import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExponentialBuckets: Hashable, Sendable, JSON.Coded {
        @Named("growthFactor")
        public var growthFactor: Double?
        @Named("numFiniteBuckets")
        public var numFiniteBuckets: Int32?
        public var scale: Double?

        public init(growthFactor: Double? = nil, numFiniteBuckets: Int32? = nil, scale: Double? = nil) {
            self.growthFactor = growthFactor
            self.numFiniteBuckets = numFiniteBuckets
            self.scale = scale
        }
    }
}
