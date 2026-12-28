import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BucketOptions: Hashable, Sendable, JSON.Coded {
        @Named("explicitBuckets")
        public var explicitBuckets: Google.CloudMonitoring.ExplicitBuckets?
        @Named("exponentialBuckets")
        public var exponentialBuckets: Google.CloudMonitoring.ExponentialBuckets?
        @Named("linearBuckets")
        public var linearBuckets: Google.CloudMonitoring.LinearBuckets?

        public init(
            explicitBuckets: Google.CloudMonitoring.ExplicitBuckets? = nil,
            exponentialBuckets: Google.CloudMonitoring.ExponentialBuckets? = nil,
            linearBuckets: Google.CloudMonitoring.LinearBuckets? = nil
        ) {
            self.explicitBuckets = explicitBuckets
            self.exponentialBuckets = exponentialBuckets
            self.linearBuckets = linearBuckets
        }
    }
}
