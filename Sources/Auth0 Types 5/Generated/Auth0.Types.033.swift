public import Auth0_Types_1
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListEventStreamDeliveriesResponseContent: Hashable, Sendable, JSON.Coded {
        public var deliveries: [Auth0.EventStreamDelivery]
        public var next: String?

        public init(deliveries: [Auth0.EventStreamDelivery], next: String? = nil) {
            self.deliveries = deliveries
            self.next = next
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListExperimentsResponseContent: Hashable, Sendable, JSON.Coded {
        public var experiments: [Auth0.ExperimentListItem]
        public var next: String?

        public init(experiments: [Auth0.ExperimentListItem], next: String? = nil) {
            self.experiments = experiments
            self.next = next
        }
    }
}
