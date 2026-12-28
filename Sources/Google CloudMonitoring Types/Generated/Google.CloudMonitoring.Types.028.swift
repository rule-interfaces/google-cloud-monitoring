import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Snooze: Hashable, Sendable, JSON.Coded {
        public var criteria: Google.CloudMonitoring.Criteria?
        @Named("displayName")
        public var displayName: String?
        public var interval: Google.CloudMonitoring.TimeInterval?
        public var name: String?

        public init(criteria: Google.CloudMonitoring.Criteria? = nil, displayName: String? = nil, interval: Google.CloudMonitoring.TimeInterval? = nil, name: String? = nil) {
            self.criteria = criteria
            self.displayName = displayName
            self.interval = interval
            self.name = name
        }
    }
}
