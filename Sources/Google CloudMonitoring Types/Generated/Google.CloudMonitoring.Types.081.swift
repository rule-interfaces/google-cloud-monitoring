public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypedValue: Hashable, Sendable, JSON.Coded {
        @Named("boolValue")
        public var boolValue: Bool?
        @Named("distributionValue")
        public var distributionValue: Google.CloudMonitoring.Distribution?
        @Named("doubleValue")
        public var doubleValue: Double?
        @Named("int64Value")
        public var int64Value: Coder::Coder.Text<Int64>?
        @Named("stringValue")
        public var stringValue: String?

        public init(
            boolValue: Bool? = nil,
            distributionValue: Google.CloudMonitoring.Distribution? = nil,
            doubleValue: Double? = nil,
            int64Value: Coder::Coder.Text<Int64>? = nil,
            stringValue: String? = nil
        ) {
            self.boolValue = boolValue
            self.distributionValue = distributionValue
            self.doubleValue = doubleValue
            self.int64Value = int64Value
            self.stringValue = stringValue
        }
    }
}
