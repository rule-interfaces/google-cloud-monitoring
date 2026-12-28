import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeSeriesDescriptor: Hashable, Sendable, JSON.Coded {
        @Named("labelDescriptors")
        public var labelDescriptors: [Google.CloudMonitoring.LabelDescriptor]?
        @Named("pointDescriptors")
        public var pointDescriptors: [Google.CloudMonitoring.ValueDescriptor]?

        public init(labelDescriptors: [Google.CloudMonitoring.LabelDescriptor]? = nil, pointDescriptors: [Google.CloudMonitoring.ValueDescriptor]? = nil) {
            self.labelDescriptors = labelDescriptors
            self.pointDescriptors = pointDescriptors
        }
    }
}
