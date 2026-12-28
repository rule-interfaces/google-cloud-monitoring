public import Coder
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationRateLimit: Hashable, Sendable, JSON.Coded {
        public var period: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?

        public init(period: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil) {
            self.period = period
        }
    }
}
