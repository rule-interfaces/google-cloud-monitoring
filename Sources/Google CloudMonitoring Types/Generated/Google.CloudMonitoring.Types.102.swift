import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorCategory: Hashable, Sendable, JSON.Coded {
        @Named("pointCount")
        public var pointCount: Int32?
        public var status: Google.CloudMonitoring.Status?

        public init(pointCount: Int32? = nil, status: Google.CloudMonitoring.Status? = nil) {
            self.pointCount = pointCount
            self.status = status
        }
    }
}
