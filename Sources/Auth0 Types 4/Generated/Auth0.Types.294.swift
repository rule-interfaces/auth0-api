public import Auth0_Types_1
public import Auth0_Types_2
import Coder_Macros
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormFieldFileConfig: Hashable, Sendable, JSON.Coded {
        public var multiple: Bool?
        public var storage: Auth0.FormFieldFileConfigStorage?
        public var categories: [Auth0.FormFieldFileConfig.Categories]?
        public var extensions: [String]?
        @Named("maxSize")
        public var maxSize: Int64?
        @Named("maxFiles")
        public var maxFiles: Int64?

        public init(
            multiple: Bool? = nil,
            storage: Auth0.FormFieldFileConfigStorage? = nil,
            categories: [Auth0.FormFieldFileConfig.Categories]? = nil,
            extensions: [String]? = nil,
            maxSize: Int64? = nil,
            maxFiles: Int64? = nil
        ) {
            self.multiple = multiple
            self.storage = storage
            self.categories = categories
            self.extensions = extensions
            self.maxSize = maxSize
            self.maxFiles = maxFiles
        }
    }
}

extension Auth0.FormFieldFileConfig.Categories {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUDIO": .audio
            case "VIDEO": .video
            case "IMAGE": .image
            case "DOCUMENT": .document
            case "ARCHIVE": .archive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .audio: "AUDIO"
        case .video: "VIDEO"
        case .image: "IMAGE"
        case .document: "DOCUMENT"
        case .archive: "ARCHIVE"
        case .other(let value): value
        }
    }
}

extension Auth0.FormFieldFileConfig {
    public enum Categories: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case audio
        case video
        case image
        case document
        case archive
        case other(String)
    }
}
