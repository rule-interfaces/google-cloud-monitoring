public import Coder
public import Google_CloudMonitoring_Types
public import IETF_RFC_3339

extension Google.CloudMonitoring.Path.Project.Group {
    public struct Members: Sendable {
        package let contract: GoogleCloudMonitoringContracts.API
        package let projectId: String
        package let groupId: String
    }
}

extension Google.CloudMonitoring.Path.Project.Group {
    public var members: Google.CloudMonitoring.Path.Project.Group.Members { .init(contract: contract, projectId: projectId, groupId: groupId) }
}

extension Google.CloudMonitoring.Path.Project.Group.Members {
    public func list(
        filter: String? = nil,
        intervalEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        intervalStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.ListGroupMembersResponse {
        try await self.contract.projects.groups.members.list(
            projectId: self.projectId,
            groupId: self.groupId,
            GoogleCloudMonitoringContracts.API.Projects.Groups.Members.Request.ListQuery(
                filter: filter,
                intervalEndTime: intervalEndTime,
                intervalStartTime: intervalStartTime,
                pageSize: pageSize,
                pageToken: pageToken,
                fields: fields
            )
        )
    }
}
