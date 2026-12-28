import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlertPolicy: Hashable, Sendable, JSON.Coded {
        @Named("alertStrategy")
        public var alertStrategy: Google.CloudMonitoring.AlertStrategy?
        public var combiner: Google.CloudMonitoring.AlertPolicy.Combiner?
        public var conditions: [Google.CloudMonitoring.Condition]?
        @Named("creationRecord")
        public var creationRecord: Google.CloudMonitoring.MutationRecord?
        @Named("displayName")
        public var displayName: String?
        public var documentation: Google.CloudMonitoring.Documentation?
        public var enabled: Bool?
        @Named("mutationRecord")
        public var mutationRecord: Google.CloudMonitoring.MutationRecord?
        public var name: String?
        @Named("notificationChannels")
        public var notificationChannels: [String]?
        public var severity: Google.CloudMonitoring.AlertPolicy.Severity?
        @Named("userLabels")
        public var userLabels: [String: String]?
        public var validity: Google.CloudMonitoring.Status?

        public init(
            alertStrategy: Google.CloudMonitoring.AlertStrategy? = nil,
            combiner: Google.CloudMonitoring.AlertPolicy.Combiner? = nil,
            conditions: [Google.CloudMonitoring.Condition]? = nil,
            creationRecord: Google.CloudMonitoring.MutationRecord? = nil,
            displayName: String? = nil,
            documentation: Google.CloudMonitoring.Documentation? = nil,
            enabled: Bool? = nil,
            mutationRecord: Google.CloudMonitoring.MutationRecord? = nil,
            name: String? = nil,
            notificationChannels: [String]? = nil,
            severity: Google.CloudMonitoring.AlertPolicy.Severity? = nil,
            userLabels: [String: String]? = nil,
            validity: Google.CloudMonitoring.Status? = nil
        ) {
            self.alertStrategy = alertStrategy
            self.combiner = combiner
            self.conditions = conditions
            self.creationRecord = creationRecord
            self.displayName = displayName
            self.documentation = documentation
            self.enabled = enabled
            self.mutationRecord = mutationRecord
            self.name = name
            self.notificationChannels = notificationChannels
            self.severity = severity
            self.userLabels = userLabels
            self.validity = validity
        }
    }
}

extension Google.CloudMonitoring.AlertPolicy.Combiner {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMBINE_UNSPECIFIED": .combineUnspecified
            case "AND": .and
            case "OR": .or
            case "AND_WITH_MATCHING_RESOURCE": .andWithMatchingResource
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .combineUnspecified: "COMBINE_UNSPECIFIED"
        case .and: "AND"
        case .or: "OR"
        case .andWithMatchingResource: "AND_WITH_MATCHING_RESOURCE"
        case .other(let value): value
        }
    }
}

extension Google.CloudMonitoring.AlertPolicy.Severity {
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

extension Google.CloudMonitoring.AlertPolicy {
    public enum Combiner: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case combineUnspecified
        case and
        case or
        case andWithMatchingResource
        case other(String)
    }
}

extension Google.CloudMonitoring.AlertPolicy {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case severityUnspecified
        case critical
        case error
        case warning
        case other(String)
    }
}
