public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Auth0Contracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AttackProtection: AttackProtection.Interface, Sendable {
        public protocol Interface {
            var botDetection: Auth0Contracts1.AttackProtection.BotDetection { get }
            var breachedPasswordDetection: Auth0Contracts1.AttackProtection.BreachedPasswordDetection { get }
            var bruteForceProtection: Auth0Contracts1.AttackProtection.BruteForceProtection { get }
            var captcha: Auth0Contracts1.AttackProtection.Captcha { get }
            var phoneProviderProtection: Auth0Contracts1.AttackProtection.PhoneProviderProtection { get }
            var suspiciousIpThrottling: Auth0Contracts1.AttackProtection.SuspiciousIpThrottling { get }
        }
    }
}

extension Auth0Contracts1.AttackProtection: HTTP.Interface {}
