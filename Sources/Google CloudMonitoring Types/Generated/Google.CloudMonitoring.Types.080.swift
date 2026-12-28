import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudFunctionV2Target: Hashable, Sendable, JSON.Coded {
        @Named("cloudRunRevision")
        public var cloudRunRevision: Google.CloudMonitoring.MonitoredResource?
        public var name: String?

        public init(cloudRunRevision: Google.CloudMonitoring.MonitoredResource? = nil, name: String? = nil) {
            self.cloudRunRevision = cloudRunRevision
            self.name = name
        }
    }
}
