public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Trigger: Hashable, Sendable, JSON.Coded {
        public var count: Int32?
        public var percent: Double?

        public init(count: Int32? = nil, percent: Double? = nil) {
            self.count = count
            self.percent = percent
        }
    }
}
