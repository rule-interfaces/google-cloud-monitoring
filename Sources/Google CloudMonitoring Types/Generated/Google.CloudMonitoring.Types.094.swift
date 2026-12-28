public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Minutes: Hashable, Sendable, JSON.Coded {
        public var periodicity: Int32?

        public init(periodicity: Int32? = nil) {
            self.periodicity = periodicity
        }
    }
}
