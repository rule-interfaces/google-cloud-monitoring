public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BooleanTest: Hashable, Sendable, JSON.Coded {
        public var column: String?

        public init(column: String? = nil) {
            self.column = column
        }
    }
}
