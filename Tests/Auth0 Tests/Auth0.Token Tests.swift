import Auth0
import Testing

@Suite struct `Auth0.Token Tests` {}

extension `Auth0.Token Tests` {
    @Test(arguments: ["example-token", ""])
    func `a token made from a string is written as that string`(text: Swift.String) {
        let token = Auth0.Token(text)

        #expect(token.description == text)
        #expect(token == Auth0.Token(rawValue: text))
    }
}
