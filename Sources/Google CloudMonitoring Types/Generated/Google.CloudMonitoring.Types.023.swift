import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationChannel: Hashable, Sendable, JSON.Coded {
        @Named("creationRecord")
        public var creationRecord: Google.CloudMonitoring.MutationRecord?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        public var enabled: Bool?
        public var labels: [String: String]?
        @Named("mutationRecords")
        public var mutationRecords: [Google.CloudMonitoring.MutationRecord]?
        public var name: String?
        public var type: String?
        @Named("userLabels")
        public var userLabels: [String: String]?
        @Named("verificationStatus")
        public var verificationStatus: Google.CloudMonitoring.NotificationChannel.VerificationStatus?

        public init(
            creationRecord: Google.CloudMonitoring.MutationRecord? = nil,
            description: String? = nil,
            displayName: String? = nil,
            enabled: Bool? = nil,
            labels: [String: String]? = nil,
            mutationRecords: [Google.CloudMonitoring.MutationRecord]? = nil,
            name: String? = nil,
            type: String? = nil,
            userLabels: [String: String]? = nil,
            verificationStatus: Google.CloudMonitoring.NotificationChannel.VerificationStatus? = nil
        ) {
            self.creationRecord = creationRecord
            self.description = description
            self.displayName = displayName
            self.enabled = enabled
            self.labels = labels
            self.mutationRecords = mutationRecords
            self.name = name
            self.type = type
            self.userLabels = userLabels
            self.verificationStatus = verificationStatus
        }
    }
}

extension Google.CloudMonitoring.NotificationChannel.VerificationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VERIFICATION_STATUS_UNSPECIFIED": .verificationStatusUnspecified
            case "UNVERIFIED": .unverified
            case "VERIFIED": .verified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .verificationStatusUnspecified: "VERIFICATION_STATUS_UNSPECIFIED"
        case .unverified: "UNVERIFIED"
        case .verified: "VERIFIED"
        case .other(let value): value
        }
    }
}

extension Google.CloudMonitoring.NotificationChannel {
    public enum VerificationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case verificationStatusUnspecified
        case unverified
        case verified
        case other(String)
    }
}
