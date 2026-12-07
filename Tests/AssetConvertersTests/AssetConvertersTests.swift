//
//  AssetConvertersTests.swift
//
//
//  Created by Nhat Dinh on 2023/05/15.
//

import XCTest

@testable import AssetConverters

final class AssetConvertersTests: XCTestCase {
    let sut = AssetConverterInteractor()

    func testCanGetAssetList() {
        XCTAssertFalse(sut.getAssetList(provider: .banxa).isEmpty)
        XCTAssertFalse(sut.getAssetList(provider: .moonpay).isEmpty)
        XCTAssertFalse(sut.getAssetList(provider: .simplex).isEmpty)
        XCTAssertFalse(sut.getAssetList(provider: .onramper).isEmpty)
    }

    func testCanConvertProviderAssetToAssetIdV2() {
        XCTAssertEqual(sut.convertProviderAssetToAssetIdV2(asset: "VERSE-ETH", provider: .banxa), "ETH-ERC20-0x249cA82617eC3DfB2589c4c17ab7EC9765350a18")
        XCTAssertEqual(sut.convertProviderAssetToAssetIdV2(asset: "VERSE-ETH", provider: .moonpay), nil)
        XCTAssertEqual(sut.convertProviderAssetToAssetIdV2(asset: "VERSE", provider: .moonpay), "ETH-ERC20-0x249cA82617eC3DfB2589c4c17ab7EC9765350a18")
        XCTAssertEqual(sut.convertProviderAssetToAssetIdV2(asset: "VERSE-ETH", provider: .simplex), nil)
    }

    func testCanConvertBaseProviderAssetToAssetIdV2() {
        XCTAssertEqual(sut.convertProviderAssetToAssetIdV2(asset: "ETH-BASE", provider: .banxa), "BASE-ETH-ETH")
        XCTAssertEqual(sut.convertProviderAssetToAssetIdV2(asset: "USDC-BASE", provider: .banxa), "BASE-ERC20-0x833589fCD6eDb6E08f4c7C32D4f71b54bdA02913")
        XCTAssertEqual(sut.convertProviderAssetToAssetIdV2(asset: "ETH_BASE", provider: .moonpay), "BASE-ETH-ETH")
        XCTAssertEqual(sut.convertProviderAssetToAssetIdV2(asset: "USDC_BASE", provider: .moonpay), "BASE-ERC20-0x833589fCD6eDb6E08f4c7C32D4f71b54bdA02913")
    }

    func testCanConvertAssetIdV2ToProviderAsset() {
        XCTAssertEqual(sut.convertAssetIdV2ToProviderAsset(assetIdV2: "ETH-ERC20-0x249cA82617eC3DfB2589c4c17ab7EC9765350a18", provider: .banxa), "VERSE-ETH")
        XCTAssertEqual(sut.convertAssetIdV2ToProviderAsset(assetIdV2: "ETH-ERC20-0x249cA82617eC3DfB2589c4c17ab7EC9765350a18", provider: .moonpay), "VERSE")
        XCTAssertEqual(sut.convertAssetIdV2ToProviderAsset(assetIdV2: "ETH-ERC20-0x249cA82617eC3DfB2589c4c17ab7EC9765350a18", provider: .simplex), nil)

        XCTAssertEqual(sut.convertAssetIdV2ToProviderAsset(assetIdV2: "eth-erc20-0x249ca82617ec3dfb2589c4c17ab7ec9765350a18", provider: .banxa), "VERSE-ETH")
        XCTAssertEqual(sut.convertAssetIdV2ToProviderAsset(assetIdV2: "eth-erc20-0x249ca82617ec3dfb2589c4c17ab7ec9765350a18", provider: .moonpay), "VERSE")
        XCTAssertEqual(sut.convertAssetIdV2ToProviderAsset(assetIdV2: "eth-erc20-0x249ca82617ec3dfb2589c4c17ab7ec9765350a18", provider: .simplex), nil)
    }

    func testCanConvertBaseAssetIdV2ToProviderAsset() {
        XCTAssertEqual(sut.convertAssetIdV2ToProviderAsset(assetIdV2: "BASE-ETH-ETH", provider: .banxa), "ETH-BASE")
        XCTAssertEqual(sut.convertAssetIdV2ToProviderAsset(assetIdV2: "BASE-ETH-ETH", provider: .moonpay), "ETH_BASE")
    }

    func testCanConvertArbitrumProviderAssetToAssetIdV2() {
        XCTAssertEqual(sut.convertProviderAssetToAssetIdV2(asset: "ETH_ARBITRUM", provider: .moonpay), "ARB1-ETH-ETH")
        XCTAssertEqual(sut.convertProviderAssetToAssetIdV2(asset: "eth_arbitrum", provider: .onramper), "ARB1-ETH-ETH")
        XCTAssertEqual(sut.convertProviderAssetToAssetIdV2(asset: "USDC_ARBITRUM", provider: .moonpay), "ARB1-ERC20-0xaf88d065e77c8cC2239327C5EDb3A432268e5831")
        XCTAssertEqual(sut.convertProviderAssetToAssetIdV2(asset: "usdc_arbitrum", provider: .onramper), "ARB1-ERC20-0xaf88d065e77c8cC2239327C5EDb3A432268e5831")
        XCTAssertEqual(sut.convertProviderAssetToAssetIdV2(asset: "USDT_ARBITRUM", provider: .moonpay), "ARB1-ERC20-0xFd086bC7CD5C481DCC9C85ebE478A1C0b69FCbb9")
        XCTAssertEqual(sut.convertProviderAssetToAssetIdV2(asset: "usdt_arbitrum", provider: .onramper), "ARB1-ERC20-0xFd086bC7CD5C481DCC9C85ebE478A1C0b69FCbb9")
        // WBTC on Arbitrum is being dropped for buy and sell, so neither provider lists it.
        XCTAssertEqual(sut.convertProviderAssetToAssetIdV2(asset: "wbtc_arbitrum", provider: .onramper), nil)
        XCTAssertEqual(sut.convertProviderAssetToAssetIdV2(asset: "WBTC_ARBITRUM", provider: .moonpay), nil)
        // Native ARB is Onramper-only: MoonPay has the asset suspended (arb_arb).
        XCTAssertEqual(sut.convertProviderAssetToAssetIdV2(asset: "arb_arbitrum", provider: .onramper), "ARB1-ERC20-0x912CE59144191C1204E64559FE8253a0e49E6548")
        XCTAssertEqual(sut.convertProviderAssetToAssetIdV2(asset: "ARB_ARBITRUM", provider: .moonpay), nil)
    }

    func testCanConvertArbitrumAssetIdV2ToProviderAsset() {
        XCTAssertEqual(sut.convertAssetIdV2ToProviderAsset(assetIdV2: "ARB1-ETH-ETH", provider: .moonpay), "ETH_ARBITRUM")
        XCTAssertEqual(sut.convertAssetIdV2ToProviderAsset(assetIdV2: "ARB1-ETH-ETH", provider: .onramper), "eth_arbitrum")
        XCTAssertEqual(sut.convertAssetIdV2ToProviderAsset(assetIdV2: "ARB1-ERC20-0xaf88d065e77c8cC2239327C5EDb3A432268e5831", provider: .moonpay), "USDC_ARBITRUM")
        XCTAssertEqual(sut.convertAssetIdV2ToProviderAsset(assetIdV2: "ARB1-ERC20-0xaf88d065e77c8cC2239327C5EDb3A432268e5831", provider: .onramper), "usdc_arbitrum")
        XCTAssertEqual(sut.convertAssetIdV2ToProviderAsset(assetIdV2: "arb1-erc20-0xaf88d065e77c8cc2239327c5edb3a432268e5831", provider: .moonpay), "USDC_ARBITRUM")
        XCTAssertEqual(sut.convertAssetIdV2ToProviderAsset(assetIdV2: "arb1-erc20-0xaf88d065e77c8cc2239327c5edb3a432268e5831", provider: .onramper), "usdc_arbitrum")
        XCTAssertEqual(sut.convertAssetIdV2ToProviderAsset(assetIdV2: "ARB1-ERC20-0xFd086bC7CD5C481DCC9C85ebE478A1C0b69FCbb9", provider: .moonpay), "USDT_ARBITRUM")
        XCTAssertEqual(sut.convertAssetIdV2ToProviderAsset(assetIdV2: "ARB1-ERC20-0xFd086bC7CD5C481DCC9C85ebE478A1C0b69FCbb9", provider: .onramper), "usdt_arbitrum")
        XCTAssertEqual(sut.convertAssetIdV2ToProviderAsset(assetIdV2: "arb1-erc20-0xfd086bc7cd5c481dcc9c85ebe478a1c0b69fcbb9", provider: .moonpay), "USDT_ARBITRUM")
        XCTAssertEqual(sut.convertAssetIdV2ToProviderAsset(assetIdV2: "arb1-erc20-0xfd086bc7cd5c481dcc9c85ebe478a1c0b69fcbb9", provider: .onramper), "usdt_arbitrum")
        XCTAssertEqual(sut.convertAssetIdV2ToProviderAsset(assetIdV2: "ARB1-ERC20-0x2f2a2543B76A4166549F7aaB2e75Bef0aefC5B0f", provider: .onramper), nil)
        XCTAssertEqual(sut.convertAssetIdV2ToProviderAsset(assetIdV2: "ARB1-ERC20-0x2f2a2543B76A4166549F7aaB2e75Bef0aefC5B0f", provider: .moonpay), nil)
        XCTAssertEqual(sut.convertAssetIdV2ToProviderAsset(assetIdV2: "ARB1-ERC20-0x912CE59144191C1204E64559FE8253a0e49E6548", provider: .onramper), "arb_arbitrum")
        XCTAssertEqual(sut.convertAssetIdV2ToProviderAsset(assetIdV2: "arb1-erc20-0x912ce59144191c1204e64559fe8253a0e49e6548", provider: .onramper), "arb_arbitrum")
        XCTAssertEqual(sut.convertAssetIdV2ToProviderAsset(assetIdV2: "ARB1-ERC20-0x912CE59144191C1204E64559FE8253a0e49E6548", provider: .moonpay), nil)
    }

    // Onramper's ID for native TRON is `trx_tron`, not `trx` (MTDB-26637). The wallet feeds this
    // value straight into the widget's `defaultCrypto`, `onlyCryptos` and `wallets=<id>:<addr>`
    // params, so a wrong ID leaves the widget with nothing selectable at all.
    func testCanConvertTronProviderAssetToAssetIdV2() {
        XCTAssertEqual(sut.convertProviderAssetToAssetIdV2(asset: "trx_tron", provider: .onramper), "TRX-TRX-TRX")
        XCTAssertEqual(sut.convertProviderAssetToAssetIdV2(asset: "usdt_tron", provider: .onramper), "TRX-TRC20-TR7NHqjeKQxGTCi8q8ZY4pL8otSzgjLj6t")
        XCTAssertEqual(sut.convertProviderAssetToAssetIdV2(asset: "TRX", provider: .moonpay), "TRX-TRX-TRX")
    }

    func testCanConvertTronAssetIdV2ToProviderAsset() {
        XCTAssertEqual(sut.convertAssetIdV2ToProviderAsset(assetIdV2: "TRX-TRX-TRX", provider: .onramper), "trx_tron")
        XCTAssertEqual(sut.convertAssetIdV2ToProviderAsset(assetIdV2: "TRX-TRC20-TR7NHqjeKQxGTCi8q8ZY4pL8otSzgjLj6t", provider: .onramper), "usdt_tron")
        XCTAssertEqual(sut.convertAssetIdV2ToProviderAsset(assetIdV2: "TRX-TRX-TRX", provider: .moonpay), "TRX")
    }

    func testCanConvertMoonpayMaticAndPolProviderAssetsToAssetIdV2() {
        XCTAssertEqual(sut.convertProviderAssetToAssetIdV2(asset: "POL_POLYGON", provider: .moonpay), "MATIC-MATIC-MATIC")
        XCTAssertEqual(sut.convertProviderAssetToAssetIdV2(asset: "MATIC_POLYGON", provider: .moonpay), "MATIC-MATIC-MATIC")
        XCTAssertEqual(sut.convertProviderAssetToAssetIdV2(asset: "POL", provider: .moonpay), "ETH-ERC20-0x455e53CBB86018Ac2B8092FdCd39d8444aFFC3F6")
        XCTAssertEqual(sut.convertProviderAssetToAssetIdV2(asset: "MATIC", provider: .moonpay), "ETH-ERC20-0x455e53CBB86018Ac2B8092FdCd39d8444aFFC3F6")
    }

    // The reverse map is built by iterating a Dictionary, so when two codes share an asset, which
    // one comes back varies between launches. Callers pick the code from MoonPay's own list.
    func testMoonpayMaticAndPolAssetIdV2ConvertToEitherProviderAsset() {
        XCTAssertTrue(["POL_POLYGON", "MATIC_POLYGON"].contains(sut.convertAssetIdV2ToProviderAsset(assetIdV2: "MATIC-MATIC-MATIC", provider: .moonpay)))
        XCTAssertTrue(["POL", "MATIC"].contains(sut.convertAssetIdV2ToProviderAsset(assetIdV2: "ETH-ERC20-0x455e53CBB86018Ac2B8092FdCd39d8444aFFC3F6", provider: .moonpay)))
    }
}
