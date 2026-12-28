import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListNotificationChannelDescriptorsResponse: Hashable, Sendable, JSON.Coded {
        @Named("channelDescriptors")
        public var channelDescriptors: [Google.CloudMonitoring.NotificationChannelDescriptor]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(channelDescriptors: [Google.CloudMonitoring.NotificationChannelDescriptor]? = nil, nextPageToken: String? = nil) {
            self.channelDescriptors = channelDescriptors
            self.nextPageToken = nextPageToken
        }
    }
}
