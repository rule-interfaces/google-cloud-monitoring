import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticMonitorTarget: Hashable, Sendable, JSON.Coded {
        @Named("cloudFunctionV2")
        public var cloudFunctionV2: Google.CloudMonitoring.CloudFunctionV2Target?

        public init(cloudFunctionV2: Google.CloudMonitoring.CloudFunctionV2Target? = nil) {
            self.cloudFunctionV2 = cloudFunctionV2
        }
    }
}
