import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PointData: Hashable, Sendable, JSON.Coded {
        @Named("timeInterval")
        public var timeInterval: Google.CloudMonitoring.TimeInterval?
        public var values: [Google.CloudMonitoring.TypedValue]?

        public init(timeInterval: Google.CloudMonitoring.TimeInterval? = nil, values: [Google.CloudMonitoring.TypedValue]? = nil) {
            self.timeInterval = timeInterval
            self.values = values
        }
    }
}
