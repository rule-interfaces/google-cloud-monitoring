import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TcpCheck: Hashable, Sendable, JSON.Coded {
        @Named("pingConfig")
        public var pingConfig: Google.CloudMonitoring.PingConfig?
        public var port: Int32?

        public init(pingConfig: Google.CloudMonitoring.PingConfig? = nil, port: Int32? = nil) {
            self.pingConfig = pingConfig
            self.port = port
        }
    }
}
