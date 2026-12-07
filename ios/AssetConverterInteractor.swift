import Foundation

public protocol AssetConverterInteractorProtocol {
    /// Get list of assetIdV2 compound keys.
    func getAssetList(provider: Provider) -> [String]
    /// Get provider specific compound key from assetIdV2 compound key.
    /// Check unit test for samples.
    func convertProviderAssetToAssetIdV2(asset: String, provider: Provider) -> String?
    /// Get assetIdV2 compound key from provider specific compound key.
    /// Check unit test for samples.
    func convertAssetIdV2ToProviderAsset(assetIdV2: String, provider: Provider) -> String?
}

public final class AssetConverterInteractor: AssetConverterInteractorProtocol {
    private struct AssetMappings {
        var assetIdsByPrimaryCode = [String: String]()
        var assetIdsByAlias = [String: String]()
        var primaryCodesByAssetId = [String: String]()
    }

    private let mappingsByProvider = ThreadSafeDictionary<Provider, AssetMappings>()

    public init() {}

    public func getAssetList(provider: Provider) -> [String] {
        guard let mappings = assetMappings(for: provider) else {
            return []
        }
        return Array(mappings.assetIdsByPrimaryCode.values)
    }

    public func convertProviderAssetToAssetIdV2(asset: String, provider: Provider) -> String? {
        let mappings = assetMappings(for: provider)
        return mappings?.assetIdsByPrimaryCode[asset] ?? mappings?.assetIdsByAlias[asset]
    }

    public func convertAssetIdV2ToProviderAsset(assetIdV2: String, provider: Provider) -> String? {
        return assetMappings(for: provider)?.primaryCodesByAssetId[assetIdV2.lowercased()]
    }

    private func assetMappings(for provider: Provider) -> AssetMappings? {
        if let cachedMappings = mappingsByProvider[provider] {
            return cachedMappings
        }

        guard let path = Bundle.module.path(forResource: provider.rawValue, ofType: "json"),
              let data = try? Data(contentsOf: URL(fileURLWithPath: path), options: .mappedIfSafe),
              let providerAssetList = try? JSONDecoder().decode(ProviderAssetList.self, from: data) else {
            return nil
        }

        var mappings = AssetMappings()
        for asset in providerAssetList.assets {
            guard let primaryCode = asset.compoundKey ?? asset.currencyCode else {
                continue
            }
            let assetId = "\(asset.blockchain)-\(asset.assetProtocol)-\(asset.assetId)"
            mappings.assetIdsByPrimaryCode[primaryCode] = assetId
            mappings.primaryCodesByAssetId[assetId.lowercased()] = primaryCode
            for alias in asset.currencyCodeAliases ?? [] {
                mappings.assetIdsByAlias[alias] = assetId
            }
        }

        mappingsByProvider[provider] = mappings
        return mappings
    }
}
