public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ForecastOptions: Hashable, Sendable, JSON.Coded {
        @Named("forecastHorizon")
        public var forecastHorizon: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?

        public init(forecastHorizon: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil) {
            self.forecastHorizon = forecastHorizon
        }
    }
}
