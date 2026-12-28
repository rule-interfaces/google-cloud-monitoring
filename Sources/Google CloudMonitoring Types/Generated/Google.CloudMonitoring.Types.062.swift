import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogMatch: Hashable, Sendable, JSON.Coded {
        public var filter: String?
        @Named("labelExtractors")
        public var labelExtractors: [String: String]?

        public init(filter: String? = nil, labelExtractors: [String: String]? = nil) {
            self.filter = filter
            self.labelExtractors = labelExtractors
        }
    }
}
