import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Hourly: Hashable, Sendable, JSON.Coded {
        @Named("minuteOffset")
        public var minuteOffset: Int32?
        public var periodicity: Int32?

        public init(minuteOffset: Int32? = nil, periodicity: Int32? = nil) {
            self.minuteOffset = minuteOffset
            self.periodicity = periodicity
        }
    }
}
