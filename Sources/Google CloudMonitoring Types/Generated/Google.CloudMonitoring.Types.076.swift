import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseStatusCode: Hashable, Sendable, JSON.Coded {
        @Named("statusClass")
        public var statusClass: Google.CloudMonitoring.ResponseStatusCode.StatusClass?
        @Named("statusValue")
        public var statusValue: Int32?

        public init(statusClass: Google.CloudMonitoring.ResponseStatusCode.StatusClass? = nil, statusValue: Int32? = nil) {
            self.statusClass = statusClass
            self.statusValue = statusValue
        }
    }
}

extension Google.CloudMonitoring.ResponseStatusCode.StatusClass {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATUS_CLASS_UNSPECIFIED": .statusClassUnspecified
            case "STATUS_CLASS_1XX": .statusClass1Xx
            case "STATUS_CLASS_2XX": .statusClass2Xx
            case "STATUS_CLASS_3XX": .statusClass3Xx
            case "STATUS_CLASS_4XX": .statusClass4Xx
            case "STATUS_CLASS_5XX": .statusClass5Xx
            case "STATUS_CLASS_ANY": .statusClassAny
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .statusClassUnspecified: "STATUS_CLASS_UNSPECIFIED"
        case .statusClass1Xx: "STATUS_CLASS_1XX"
        case .statusClass2Xx: "STATUS_CLASS_2XX"
        case .statusClass3Xx: "STATUS_CLASS_3XX"
        case .statusClass4Xx: "STATUS_CLASS_4XX"
        case .statusClass5Xx: "STATUS_CLASS_5XX"
        case .statusClassAny: "STATUS_CLASS_ANY"
        case .other(let value): value
        }
    }
}

extension Google.CloudMonitoring.ResponseStatusCode {
    public enum StatusClass: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case statusClassUnspecified
        case statusClass1Xx
        case statusClass2Xx
        case statusClass3Xx
        case statusClass4Xx
        case statusClass5Xx
        case statusClassAny
        case other(String)
    }
}
