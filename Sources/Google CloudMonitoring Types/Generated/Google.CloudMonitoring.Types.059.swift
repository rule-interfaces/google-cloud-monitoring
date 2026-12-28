public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationChannelStrategy: Hashable, Sendable, JSON.Coded {
        @Named("notificationChannelNames")
        public var notificationChannelNames: [String]?
        @Named("renotifyInterval")
        public var renotifyInterval: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?

        public init(notificationChannelNames: [String]? = nil, renotifyInterval: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil) {
            self.notificationChannelNames = notificationChannelNames
            self.renotifyInterval = renotifyInterval
        }
    }
}
