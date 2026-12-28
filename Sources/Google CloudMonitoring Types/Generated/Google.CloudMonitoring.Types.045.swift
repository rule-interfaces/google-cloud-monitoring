import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListServicesResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        public var services: [Google.CloudMonitoring.Service]?

        public init(nextPageToken: String? = nil, services: [Google.CloudMonitoring.Service]? = nil) {
            self.nextPageToken = nextPageToken
            self.services = services
        }
    }
}
