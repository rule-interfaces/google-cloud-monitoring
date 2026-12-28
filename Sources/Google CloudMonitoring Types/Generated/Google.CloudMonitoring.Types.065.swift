import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SqlCondition: Hashable, Sendable, JSON.Coded {
        @Named("booleanTest")
        public var booleanTest: Google.CloudMonitoring.BooleanTest?
        public var daily: Google.CloudMonitoring.Daily?
        public var hourly: Google.CloudMonitoring.Hourly?
        public var minutes: Google.CloudMonitoring.Minutes?
        public var query: String?
        @Named("rowCountTest")
        public var rowCountTest: Google.CloudMonitoring.RowCountTest?

        public init(
            booleanTest: Google.CloudMonitoring.BooleanTest? = nil,
            daily: Google.CloudMonitoring.Daily? = nil,
            hourly: Google.CloudMonitoring.Hourly? = nil,
            minutes: Google.CloudMonitoring.Minutes? = nil,
            query: String? = nil,
            rowCountTest: Google.CloudMonitoring.RowCountTest? = nil
        ) {
            self.booleanTest = booleanTest
            self.daily = daily
            self.hourly = hourly
            self.minutes = minutes
            self.query = query
            self.rowCountTest = rowCountTest
        }
    }
}
