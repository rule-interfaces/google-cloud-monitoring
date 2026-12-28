import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceGroup: Hashable, Sendable, JSON.Coded {
        @Named("groupId")
        public var groupId: String?
        @Named("resourceType")
        public var resourceType: Google.CloudMonitoring.ResourceGroup.ResourceType?

        public init(groupId: String? = nil, resourceType: Google.CloudMonitoring.ResourceGroup.ResourceType? = nil) {
            self.groupId = groupId
            self.resourceType = resourceType
        }
    }
}

extension Google.CloudMonitoring.ResourceGroup.ResourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RESOURCE_TYPE_UNSPECIFIED": .resourceTypeUnspecified
            case "INSTANCE": .instance
            case "AWS_ELB_LOAD_BALANCER": .awsElbLoadBalancer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .resourceTypeUnspecified: "RESOURCE_TYPE_UNSPECIFIED"
        case .instance: "INSTANCE"
        case .awsElbLoadBalancer: "AWS_ELB_LOAD_BALANCER"
        case .other(let value): value
        }
    }
}

extension Google.CloudMonitoring.ResourceGroup {
    public enum ResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case resourceTypeUnspecified
        case instance
        case awsElbLoadBalancer
        case other(String)
    }
}
