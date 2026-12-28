public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlertStrategy: Hashable, Sendable, JSON.Coded {
        @Named("autoClose")
        public var autoClose: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("notificationChannelStrategy")
        public var notificationChannelStrategy: [Google.CloudMonitoring.NotificationChannelStrategy]?
        @Named("notificationPrompts")
        public var notificationPrompts: [Google.CloudMonitoring.AlertStrategy.NotificationPrompts]?
        @Named("notificationRateLimit")
        public var notificationRateLimit: Google.CloudMonitoring.NotificationRateLimit?

        public init(
            autoClose: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            notificationChannelStrategy: [Google.CloudMonitoring.NotificationChannelStrategy]? = nil,
            notificationPrompts: [Google.CloudMonitoring.AlertStrategy.NotificationPrompts]? = nil,
            notificationRateLimit: Google.CloudMonitoring.NotificationRateLimit? = nil
        ) {
            self.autoClose = autoClose
            self.notificationChannelStrategy = notificationChannelStrategy
            self.notificationPrompts = notificationPrompts
            self.notificationRateLimit = notificationRateLimit
        }
    }
}

extension Google.CloudMonitoring.AlertStrategy.NotificationPrompts {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NOTIFICATION_PROMPT_UNSPECIFIED": .notificationPromptUnspecified
            case "OPENED": .opened
            case "CLOSED": .closed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notificationPromptUnspecified: "NOTIFICATION_PROMPT_UNSPECIFIED"
        case .opened: "OPENED"
        case .closed: "CLOSED"
        case .other(let value): value
        }
    }
}

extension Google.CloudMonitoring.AlertStrategy {
    public enum NotificationPrompts: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notificationPromptUnspecified
        case opened
        case closed
        case other(String)
    }
}
