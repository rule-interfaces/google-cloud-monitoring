import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListServiceLevelObjectivesResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("serviceLevelObjectives")
        public var serviceLevelObjectives: [Google.CloudMonitoring.ServiceLevelObjective]?

        public init(nextPageToken: String? = nil, serviceLevelObjectives: [Google.CloudMonitoring.ServiceLevelObjective]? = nil) {
            self.nextPageToken = nextPageToken
            self.serviceLevelObjectives = serviceLevelObjectives
        }
    }
}
