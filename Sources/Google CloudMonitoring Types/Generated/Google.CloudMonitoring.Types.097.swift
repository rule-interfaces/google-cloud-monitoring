public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LabelValue: Hashable, Sendable, JSON.Coded {
        @Named("boolValue")
        public var boolValue: Bool?
        @Named("int64Value")
        public var int64Value: Coder::Coder.Text<Int64>?
        @Named("stringValue")
        public var stringValue: String?

        public init(boolValue: Bool? = nil, int64Value: Coder::Coder.Text<Int64>? = nil, stringValue: String? = nil) {
            self.boolValue = boolValue
            self.int64Value = int64Value
            self.stringValue = stringValue
        }
    }
}
