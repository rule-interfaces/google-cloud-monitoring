import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListNotificationChannelsResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("notificationChannels")
        public var notificationChannels: [Google.CloudMonitoring.NotificationChannel]?
        @Named("totalSize")
        public var totalSize: Int32?

        public init(nextPageToken: String? = nil, notificationChannels: [Google.CloudMonitoring.NotificationChannel]? = nil, totalSize: Int32? = nil) {
            self.nextPageToken = nextPageToken
            self.notificationChannels = notificationChannels
            self.totalSize = totalSize
        }
    }
}
