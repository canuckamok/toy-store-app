import Foundation

/// All app-wide configuration constants.
/// Swap BackendBaseURL between local dev and production here.
enum AppConfig {

    // MARK: – Backend

    /// The base URL of the Cloudflare Worker proxy.
    /// Change this to "http://localhost:8787" during local `wrangler dev` sessions.
    static let backendBaseURL = "https://toy-payment-proxy.YOUR_SUBDOMAIN.workers.dev"

    /// Simple shared secret sent in every proxy request as `X-App-Token`.
    /// Not a security silver-bullet — prevents casual abuse only.
    /// The actual value must match APP_TOKEN wrangler secret.
    ///
    /// Stored as an XOR-obfuscated byte array so the plaintext isn't a grep-able literal.
    static let appToken: String = {
        // Replace this array with the output of `encode_token.py` (see backend/README.md).
        // Default placeholder: "ToyPayApp2024" XOR 0x5A
        let encoded: [UInt8] = [0x0E, 0x34, 0x3B, 0x2E, 0x3B, 0x2F, 0x0F, 0x3F, 0x3B, 0x09, 0x78, 0x58, 0x5A]
        let key: UInt8 = 0x5A
        let decoded = encoded.map { $0 ^ key }
        return String(bytes: decoded, encoding: .utf8) ?? ""
    }()

    // MARK: – Tax

    /// Ontario HST — displayed on receipt as a flat line item.
    static let taxRate: Double = 0.13

    // MARK: – Vision

    /// Confidence threshold below which local Vision result is discarded
    /// and the image is sent to the cloud classify endpoint.
    static let localVisionConfidenceThreshold: Float = 0.75

    // MARK: – Timing

    /// Celebration screen auto-advances to receipt after this duration (seconds).
    /// Extended to 4.0s — children need longer reward feedback to feel the win.
    static let celebrationDuration: Double = 4.0

    // MARK: – AI / Network

    /// When true the app calls the backend /classify endpoint (Gemini) for items
    /// that MobileNetV2 + OCR cannot confidently identify.
    /// Set to false for fully offline / self-contained operation.
    ///
    /// Trade-off: with false, items the on-device pipeline cannot read will show
    /// as "Mystery Item" with an emoji placeholder sprite rather than a cloud-
    /// derived name. Core toy-store play loop is unaffected.
    static let enableCloudClassification: Bool = true

    /// When true the app calls the backend /generate-sprite endpoint to create
    /// pixel-art sprites for items not in the local bundle.
    /// Default false — local bundle + emoji fallback is sufficient and keeps the
    /// app fully offline after first install.
    static let enableCloudSpriteGeneration: Bool = false

    // MARK: – NFC

    static let nfcScanMessage = "Hold your card near the back of the phone"

    // MARK: – Sprite

    /// Disk cache directory name for generated sprites.
    static let spriteCacheDirectory = "GeneratedSprites"
}
