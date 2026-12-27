import Auth0
import Auth0_Test_Support
import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import HTTP_Router_Stream
import IETF_RFC_9110
import JSON
import Testing

@Suite struct `Auth0.API Tests` {}

extension `Auth0.API Tests` {
    static func json(_ text: Swift.String) throws -> JSON {
        let bytes = text.utf8.map(Byte.init(bitPattern:))
        return try JSON.coder.parse(bytes.span)
    }

    static func members(_ json: JSON) -> [Swift.String: JSON] {
        Dictionary(uniqueKeysWithValues: (json.object ?? []).map { ($0.key, $0.value) })
    }

    static func answering(
        _ status: IETF.RFC.`9110`.Status,
        _ body: Swift.String,
        type: Swift.String = "application/json"
    ) -> Auth0.Path {
        Auth0.Path(
            Auth0.API(sending: { _ in
                var response = HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
                response.headers.append(IETF.RFC.`9110`.Field(name: .contentType, value: .init(unchecked: type)))
                return response
            })
        )
    }

    @Test
    func `a role reply is read and written back`() throws {
        let example = #"{"id":"rol_1","name":"editor","description":"Edits"}"#
        let role = try Auth0.CreateRoleResponseContent.coder.parse(json: Self.json(example))

        #expect(role.id == "rol_1")
        #expect(role.name == "editor")
        #expect(try Self.members(Auth0.CreateRoleResponseContent.coder.json(role)) == Self.members(Self.json(example)))
    }

    @Test
    func `a user reply is read`() async throws {
        let router = Self.answering(.ok, #"{"user_id":"auth0|123","email":"jane@example.com","email_verified":true,"logins_count":3}"#)
        let user = try await router.users("auth0|123").get()

        #expect(user.userId == "auth0|123")
        #expect(user.emailVerified == true)
        #expect(user.loginsCount == 3)
    }

    @Test
    func `the events of the documentation are read by their names`() async throws {
        let body = """
            event: user.created
            id: MTIzNDIzNDEzCg==
            data: {"offset":"MTIzNDIzNDEzCg==","event":{"specversion":"1.0","id":"evt_abc123","type":"user.created","source":"urn:auth0:tenant","time":"2025-06-01T12:00:00Z","a0tenant":"tenant","a0stream":"est_1","data":{"object":{"user_id":"auth0|123","email":"jane@example.com","created_at":"2025-06-01T12:00:00.000Z","updated_at":"2025-06-01T12:00:00.000Z","identities":[]}}}}

            event: offset-only
            id: 4LcuTXmVDASuNRQt
            data: {"offset":"4LcuTXmVDASuNRQt"}


            """
        let router = Self.answering(.ok, body, type: "text/event-stream")
        var names: [Swift.String] = []
        var offsets: [Swift.String] = []
        for try await part in try await router.events.get() {
            switch part {
            case .eventStreamCloudEventUserCreated(let message):
                names.append("user.created")
                offsets.append(message.data.offset)

            case .eventStreamCloudEventOffsetOnlyMessage(let message):
                names.append("offset-only")
                offsets.append(message.data.offset)

            default:
                names.append("other")
            }
        }

        #expect(names == ["user.created", "offset-only"])
        #expect(offsets == ["MTIzNDIzNDEzCg==", "4LcuTXmVDASuNRQt"])
    }

    @Test
    func `a refusal gives Auth0's error code and words`() async {
        let router = Self.answering(
            .conflict,
            #"{"statusCode":409,"error":"Conflict","errorCode":"auth0_idp_error","message":"The user already exists."}"#
        )

        await #expect(
            throws: Auth0.Failure.refused(.conflict, code: "auth0_idp_error", reason: "The user already exists.")
        ) {
            _ = try await router.roles.list()
        }
    }

    @Test
    func `a refusal is written as it is read`() throws {
        let failure = Auth0.Failure.refused(.badRequest, code: "invalid_body", reason: "Payload validation error")
        var response = HTTP.Router.Response(status: .ok)
        try Auth0.Failure.refusal.serialize(failure, into: &response)

        #expect(try Auth0.Failure.refusal.parse(&response) == failure)
    }

    @Test(arguments: [
        "/api/v2/clients/search",
        "/api/v2/organizations/search",
        "/api/v2/organizations/name/acme",
        "/api/v2/branding/themes/default",
        "/api/v2/keys/signing",
        "/api/v2/users-by-email?email=jane",
    ])
    func `calls with similar addresses are each read back`(reference: Swift.String) throws {
        let request = HTTP.Router.Request(method: .get, target: try .init(reference))
        let call = try Auth0.API.router.call(for: request)

        #expect(try Auth0.API.router.request(for: call).target.reference == reference)
    }
}
