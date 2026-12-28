import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeSeriesData: Hashable, Sendable, JSON.Coded {
        @Named("labelValues")
        public var labelValues: [Google.CloudMonitoring.LabelValue]?
        @Named("pointData")
        public var pointData: [Google.CloudMonitoring.PointData]?

        public init(labelValues: [Google.CloudMonitoring.LabelValue]? = nil, pointData: [Google.CloudMonitoring.PointData]? = nil) {
            self.labelValues = labelValues
            self.pointData = pointData
        }
    }
}
