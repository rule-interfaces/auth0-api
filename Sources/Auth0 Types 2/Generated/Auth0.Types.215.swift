public import Auth0_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogStreamEventGridSink: Hashable, Sendable, JSON.Coded {
        @Named("azureSubscriptionId")
        public var azureSubscriptionId: String
        @Named("azureRegion")
        public var azureRegion: Auth0.LogStreamEventGridSink.AzureRegion
        @Named("azureResourceGroup")
        public var azureResourceGroup: String
        @Named("azurePartnerTopic")
        public var azurePartnerTopic: String?

        public init(azureSubscriptionId: String, azureRegion: Auth0.LogStreamEventGridSink.AzureRegion, azureResourceGroup: String, azurePartnerTopic: String? = nil) {
            self.azureSubscriptionId = azureSubscriptionId
            self.azureRegion = azureRegion
            self.azureResourceGroup = azureResourceGroup
            self.azurePartnerTopic = azurePartnerTopic
        }
    }
}

extension Auth0.LogStreamEventGridSink.AzureRegion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "australiacentral": .australiacentral
            case "australiaeast": .australiaeast
            case "australiasoutheast": .australiasoutheast
            case "brazilsouth": .brazilsouth
            case "canadacentral": .canadacentral
            case "canadaeast": .canadaeast
            case "centralindia": .centralindia
            case "centralus": .centralus
            case "eastasia": .eastasia
            case "eastus": .eastus
            case "eastus2": .eastus2
            case "francecentral": .francecentral
            case "germanywestcentral": .germanywestcentral
            case "japaneast": .japaneast
            case "japanwest": .japanwest
            case "koreacentral": .koreacentral
            case "koreasouth": .koreasouth
            case "northcentralus": .northcentralus
            case "northeurope": .northeurope
            case "norwayeast": .norwayeast
            case "southafricanorth": .southafricanorth
            case "southcentralus": .southcentralus
            case "southeastasia": .southeastasia
            case "southindia": .southindia
            case "swedencentral": .swedencentral
            case "switzerlandnorth": .switzerlandnorth
            case "uaenorth": .uaenorth
            case "uksouth": .uksouth
            case "ukwest": .ukwest
            case "westcentralus": .westcentralus
            case "westeurope": .westeurope
            case "westindia": .westindia
            case "westus": .westus
            case "westus2": .westus2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .australiacentral: "australiacentral"
        case .australiaeast: "australiaeast"
        case .australiasoutheast: "australiasoutheast"
        case .brazilsouth: "brazilsouth"
        case .canadacentral: "canadacentral"
        case .canadaeast: "canadaeast"
        case .centralindia: "centralindia"
        case .centralus: "centralus"
        case .eastasia: "eastasia"
        case .eastus: "eastus"
        case .eastus2: "eastus2"
        case .francecentral: "francecentral"
        case .germanywestcentral: "germanywestcentral"
        case .japaneast: "japaneast"
        case .japanwest: "japanwest"
        case .koreacentral: "koreacentral"
        case .koreasouth: "koreasouth"
        case .northcentralus: "northcentralus"
        case .northeurope: "northeurope"
        case .norwayeast: "norwayeast"
        case .southafricanorth: "southafricanorth"
        case .southcentralus: "southcentralus"
        case .southeastasia: "southeastasia"
        case .southindia: "southindia"
        case .swedencentral: "swedencentral"
        case .switzerlandnorth: "switzerlandnorth"
        case .uaenorth: "uaenorth"
        case .uksouth: "uksouth"
        case .ukwest: "ukwest"
        case .westcentralus: "westcentralus"
        case .westeurope: "westeurope"
        case .westindia: "westindia"
        case .westus: "westus"
        case .westus2: "westus2"
        case .other(let value): value
        }
    }
}

extension Auth0.LogStreamEventGridSink {
    public enum AzureRegion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case australiacentral
        case australiaeast
        case australiasoutheast
        case brazilsouth
        case canadacentral
        case canadaeast
        case centralindia
        case centralus
        case eastasia
        case eastus
        case eastus2
        case francecentral
        case germanywestcentral
        case japaneast
        case japanwest
        case koreacentral
        case koreasouth
        case northcentralus
        case northeurope
        case norwayeast
        case southafricanorth
        case southcentralus
        case southeastasia
        case southindia
        case swedencentral
        case switzerlandnorth
        case uaenorth
        case uksouth
        case ukwest
        case westcentralus
        case westeurope
        case westindia
        case westus
        case westus2
        case other(String)
    }
}
