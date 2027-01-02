import Google_CloudMonitoring
import Google_CloudMonitoring_Test_Support
import Testing

@Suite struct `Google.CloudMonitoring.API.Laws Tests` {}

extension `Google.CloudMonitoring.API.Laws Tests` {
    static let calls: [(call: Google.CloudMonitoring.API.Call, method: HTTP.Method, target: String)] = [
        (.projects(.alertPolicies(.get(.init(projectId: "p", alertPolicyId: "a", .init())))), .get, "/v3/projects/p/alertPolicies/a"),
        (.projects(.alerts(.list(.init(projectId: "p", .init(pageSize: 2))))), .get, "/v3/projects/p/alerts?pageSize=2"),
        (.projects(.notificationChannels(.verify(.init(projectId: "p", notificationChannelId: "n", .init(), .init(code: "1"))))), .post, "/v3/projects/p/notificationChannels/n:verify"),
        (.services(.get(.init(parentType: "projects", parentId: "p", serviceId: "s", .init()))), .get, "/v3/projects/p/services/s"),
        (.uptimeCheckIps(.list(.init(.init(pageSize: 2)))), .get, "/v3/uptimeCheckIps?pageSize=2"),
    ]

    @Test(arguments: calls)
    func `a call type is named, sent to its address and read back through the public import`(
        call: Google.CloudMonitoring.API.Call,
        method: HTTP.Method,
        target: String
    ) throws {
        let request = try Google.CloudMonitoring.API.router.request(for: call)
        #expect(request.method == method)
        #expect(request.target.reference == target)
        #expect(try Google.CloudMonitoring.API.Laws.reads(call))
    }

    @Test
    func `each nested interface reads back a call through its own router`() throws {
        #expect(try Google.CloudMonitoring.API.Folders.Laws.reads(.timeSeries(.list(.init(folderId: "x", .init())))))
        #expect(try Google.CloudMonitoring.API.Folders.TimeSeries.Laws.reads(.list(.init(folderId: "x", .init()))))
        #expect(try Google.CloudMonitoring.API.Organizations.Laws.reads(.timeSeries(.list(.init(organizationId: "x", .init())))))
        #expect(try Google.CloudMonitoring.API.Organizations.TimeSeries.Laws.reads(.list(.init(organizationId: "x", .init()))))
        #expect(try Google.CloudMonitoring.API.Projects.Laws.reads(.collectdTimeSeries(.init(projectId: "x", .init(), .init()))))
        #expect(try Google.CloudMonitoring.API.Projects.AlertPolicies.Laws.reads(.list(.init(projectId: "x", .init()))))
        #expect(try Google.CloudMonitoring.API.Projects.Alerts.Laws.reads(.list(.init(projectId: "x", .init()))))
        #expect(try Google.CloudMonitoring.API.Projects.Groups.Laws.reads(.list(.init(projectId: "x", .init()))))
        #expect(try Google.CloudMonitoring.API.Projects.Groups.Members.Laws.reads(.list(.init(projectId: "x", groupId: "x", .init()))))
        #expect(try Google.CloudMonitoring.API.Projects.MetricDescriptors.Laws.reads(.list(.init(projectId: "x", .init()))))
        #expect(try Google.CloudMonitoring.API.Projects.MonitoredResourceDescriptors.Laws.reads(.list(.init(projectId: "x", .init()))))
        #expect(try Google.CloudMonitoring.API.Projects.NotificationChannelDescriptors.Laws.reads(.list(.init(projectId: "x", .init()))))
        #expect(try Google.CloudMonitoring.API.Projects.NotificationChannels.Laws.reads(.list(.init(projectId: "x", .init()))))
        #expect(try Google.CloudMonitoring.API.Projects.Snoozes.Laws.reads(.list(.init(projectId: "x", .init()))))
        #expect(try Google.CloudMonitoring.API.Projects.TimeSeries.Laws.reads(.list(.init(projectId: "x", .init()))))
        #expect(try Google.CloudMonitoring.API.Projects.UptimeCheckConfigs.Laws.reads(.list(.init(projectId: "x", .init()))))
        #expect(try Google.CloudMonitoring.API.Services.Laws.reads(.list(.init(parentType: "x", parentId: "x", .init()))))
        #expect(try Google.CloudMonitoring.API.Services.ServiceLevelObjectives.Laws.reads(.list(.init(parentType: "x", parentId: "x", serviceId: "x", .init()))))
        #expect(try Google.CloudMonitoring.API.UptimeCheckIps.Laws.reads(.list(.init(.init()))))
    }
}
