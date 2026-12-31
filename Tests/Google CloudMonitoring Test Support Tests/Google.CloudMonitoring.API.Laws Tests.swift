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
}
