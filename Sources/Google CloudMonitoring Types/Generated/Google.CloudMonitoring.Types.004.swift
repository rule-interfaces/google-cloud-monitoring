import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Condition: Hashable, Sendable, JSON.Coded {
        @Named("conditionAbsent")
        public var conditionAbsent: Google.CloudMonitoring.MetricAbsence?
        @Named("conditionMatchedLog")
        public var conditionMatchedLog: Google.CloudMonitoring.LogMatch?
        @Named("conditionMonitoringQueryLanguage")
        public var conditionMonitoringQueryLanguage: Google.CloudMonitoring.MonitoringQueryLanguageCondition?
        @Named("conditionPrometheusQueryLanguage")
        public var conditionPrometheusQueryLanguage: Google.CloudMonitoring.PrometheusQueryLanguageCondition?
        @Named("conditionSql")
        public var conditionSql: Google.CloudMonitoring.SqlCondition?
        @Named("conditionThreshold")
        public var conditionThreshold: Google.CloudMonitoring.MetricThreshold?
        @Named("displayName")
        public var displayName: String?
        public var name: String?

        @inline(never)
        public init(
            conditionAbsent: Google.CloudMonitoring.MetricAbsence? = nil,
            conditionMatchedLog: Google.CloudMonitoring.LogMatch? = nil,
            conditionMonitoringQueryLanguage: Google.CloudMonitoring.MonitoringQueryLanguageCondition? = nil,
            conditionPrometheusQueryLanguage: Google.CloudMonitoring.PrometheusQueryLanguageCondition? = nil,
            conditionSql: Google.CloudMonitoring.SqlCondition? = nil,
            conditionThreshold: Google.CloudMonitoring.MetricThreshold? = nil,
            displayName: String? = nil,
            name: String? = nil
        ) {
            self.conditionAbsent = conditionAbsent
            self.conditionMatchedLog = conditionMatchedLog
            self.conditionMonitoringQueryLanguage = conditionMonitoringQueryLanguage
            self.conditionPrometheusQueryLanguage = conditionPrometheusQueryLanguage
            self.conditionSql = conditionSql
            self.conditionThreshold = conditionThreshold
            self.displayName = displayName
            self.name = name
        }
    }
}
