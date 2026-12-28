import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PolicySnapshot: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String?
        public var name: String?
        public var severity: Google.CloudMonitoring.PolicySnapshot.Severity?
        @Named("userLabels")
        public var userLabels: [String: String]?

        public init(displayName: String? = nil, name: String? = nil, severity: Google.CloudMonitoring.PolicySnapshot.Severity? = nil, userLabels: [String: String]? = nil) {
            self.displayName = displayName
            self.name = name
            self.severity = severity
            self.userLabels = userLabels
        }
    }
}

extension Google.CloudMonitoring.PolicySnapshot.Severity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SEVERITY_UNSPECIFIED": .severityUnspecified
            case "CRITICAL": .critical
            case "ERROR": .error
            case "WARNING": .warning
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .severityUnspecified: "SEVERITY_UNSPECIFIED"
        case .critical: "CRITICAL"
        case .error: "ERROR"
        case .warning: "WARNING"
        case .other(let value): value
        }
    }
}

extension Google.CloudMonitoring.PolicySnapshot {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case severityUnspecified
        case critical
        case error
        case warning
        case other(String)
    }
}
