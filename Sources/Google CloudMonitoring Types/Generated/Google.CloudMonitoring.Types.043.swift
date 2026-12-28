import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceLevelIndicator: Hashable, Sendable, JSON.Coded {
        @Named("basicSli")
        public var basicSli: Google.CloudMonitoring.BasicSli?
        @Named("requestBased")
        public var requestBased: Google.CloudMonitoring.RequestBasedSli?
        @Named("windowsBased")
        public var windowsBased: Google.CloudMonitoring.WindowsBasedSli?

        public init(basicSli: Google.CloudMonitoring.BasicSli? = nil, requestBased: Google.CloudMonitoring.RequestBasedSli? = nil, windowsBased: Google.CloudMonitoring.WindowsBasedSli? = nil) {
            self.basicSli = basicSli
            self.requestBased = requestBased
            self.windowsBased = windowsBased
        }
    }
}
