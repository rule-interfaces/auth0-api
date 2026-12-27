import Coder_Macros
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientAddonAzureBlob: Hashable, Sendable, JSON.Coded {
        @Named("accountName")
        public var accountName: String?
        @Named("storageAccessKey")
        public var storageAccessKey: String?
        @Named("containerName")
        public var containerName: String?
        @Named("blobName")
        public var blobName: String?
        public var expiration: Int64?
        @Named("signedIdentifier")
        public var signedIdentifier: String?
        public var blobRead: Bool?
        public var blobWrite: Bool?
        public var blobDelete: Bool?
        public var containerRead: Bool?
        public var containerWrite: Bool?
        public var containerDelete: Bool?
        public var containerList: Bool?
        @Rest
        public var additional: [String: JSON]

        public init(
            accountName: String? = nil,
            storageAccessKey: String? = nil,
            containerName: String? = nil,
            blobName: String? = nil,
            expiration: Int64? = nil,
            signedIdentifier: String? = nil,
            blobRead: Bool? = nil,
            blobWrite: Bool? = nil,
            blobDelete: Bool? = nil,
            containerRead: Bool? = nil,
            containerWrite: Bool? = nil,
            containerDelete: Bool? = nil,
            containerList: Bool? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.accountName = accountName
            self.storageAccessKey = storageAccessKey
            self.containerName = containerName
            self.blobName = blobName
            self.expiration = expiration
            self.signedIdentifier = signedIdentifier
            self.blobRead = blobRead
            self.blobWrite = blobWrite
            self.blobDelete = blobDelete
            self.containerRead = containerRead
            self.containerWrite = containerWrite
            self.containerDelete = containerDelete
            self.containerList = containerList
            self.additional = additional
        }
    }
}
