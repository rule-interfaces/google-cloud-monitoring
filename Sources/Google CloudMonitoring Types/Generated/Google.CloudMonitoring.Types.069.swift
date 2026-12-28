import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitoredResourceMetadata: Hashable, Sendable, JSON.Coded {
        @Named("systemLabels")
        public var systemLabels: [String: JSON]?
        @Named("userLabels")
        public var userLabels: [String: String]?

        public init(systemLabels: [String: JSON]? = nil, userLabels: [String: String]? = nil) {
            self.systemLabels = systemLabels
            self.userLabels = userLabels
        }
    }
}
