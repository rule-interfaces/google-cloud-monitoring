public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Point: Hashable, Sendable, JSON.Coded {
        public var interval: Google.CloudMonitoring.TimeInterval?
        public var value: Google.CloudMonitoring.TypedValue?

        public init(interval: Google.CloudMonitoring.TimeInterval? = nil, value: Google.CloudMonitoring.TypedValue? = nil) {
            self.interval = interval
            self.value = value
        }
    }
}
