import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogMetadata: Hashable, Sendable, JSON.Coded {
        @Named("extractedLabels")
        public var extractedLabels: [String: String]?

        public init(extractedLabels: [String: String]? = nil) {
            self.extractedLabels = extractedLabels
        }
    }
}
