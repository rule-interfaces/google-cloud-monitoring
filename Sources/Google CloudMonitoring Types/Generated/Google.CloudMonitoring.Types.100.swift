public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Distribution: Hashable, Sendable, JSON.Coded {
        @Named("bucketCounts")
        public var bucketCounts: [Coder::Coder.Text<Int64>]?
        @Named("bucketOptions")
        public var bucketOptions: Google.CloudMonitoring.BucketOptions?
        public var count: Coder::Coder.Text<Int64>?
        public var exemplars: [Google.CloudMonitoring.Exemplar]?
        public var mean: Double?
        public var range: Google.CloudMonitoring.Range?
        @Named("sumOfSquaredDeviation")
        public var sumOfSquaredDeviation: Double?

        public init(
            bucketCounts: [Coder::Coder.Text<Int64>]? = nil,
            bucketOptions: Google.CloudMonitoring.BucketOptions? = nil,
            count: Coder::Coder.Text<Int64>? = nil,
            exemplars: [Google.CloudMonitoring.Exemplar]? = nil,
            mean: Double? = nil,
            range: Google.CloudMonitoring.Range? = nil,
            sumOfSquaredDeviation: Double? = nil
        ) {
            self.bucketCounts = bucketCounts
            self.bucketOptions = bucketOptions
            self.count = count
            self.exemplars = exemplars
            self.mean = mean
            self.range = range
            self.sumOfSquaredDeviation = sumOfSquaredDeviation
        }
    }
}
