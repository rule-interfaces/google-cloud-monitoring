import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PingConfig: Hashable, Sendable, JSON.Coded {
        @Named("pingsCount")
        public var pingsCount: Int32?

        public init(pingsCount: Int32? = nil) {
            self.pingsCount = pingsCount
        }
    }
}
