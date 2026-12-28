import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinearBuckets: Hashable, Sendable, JSON.Coded {
        @Named("numFiniteBuckets")
        public var numFiniteBuckets: Int32?
        public var offset: Double?
        public var width: Double?

        public init(numFiniteBuckets: Int32? = nil, offset: Double? = nil, width: Double? = nil) {
            self.numFiniteBuckets = numFiniteBuckets
            self.offset = offset
            self.width = width
        }
    }
}
