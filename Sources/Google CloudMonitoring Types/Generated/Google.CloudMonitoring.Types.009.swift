public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Alert: Hashable, Sendable, JSON.Coded {
        @Named("closeTime")
        public var closeTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var log: Google.CloudMonitoring.LogMetadata?
        public var metadata: Google.CloudMonitoring.MonitoredResourceMetadata?
        public var metric: Google.CloudMonitoring.Metric?
        public var name: String?
        @Named("openTime")
        public var openTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var policy: Google.CloudMonitoring.PolicySnapshot?
        public var resource: Google.CloudMonitoring.MonitoredResource?
        public var state: Google.CloudMonitoring.Alert.State?

        public init(
            closeTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            log: Google.CloudMonitoring.LogMetadata? = nil,
            metadata: Google.CloudMonitoring.MonitoredResourceMetadata? = nil,
            metric: Google.CloudMonitoring.Metric? = nil,
            name: String? = nil,
            openTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            policy: Google.CloudMonitoring.PolicySnapshot? = nil,
            resource: Google.CloudMonitoring.MonitoredResource? = nil,
            state: Google.CloudMonitoring.Alert.State? = nil
        ) {
            self.closeTime = closeTime
            self.log = log
            self.metadata = metadata
            self.metric = metric
            self.name = name
            self.openTime = openTime
            self.policy = policy
            self.resource = resource
            self.state = state
        }
    }
}

extension Google.CloudMonitoring.Alert.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "OPEN": .open
            case "CLOSED": .closed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .open: "OPEN"
        case .closed: "CLOSED"
        case .other(let value): value
        }
    }
}

extension Google.CloudMonitoring.Alert {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case open
        case closed
        case other(String)
    }
}
