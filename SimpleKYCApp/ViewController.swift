import UIKit
import HyperKYC

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        print("✅ HyperKYC iOS Demo Loaded")
    }

    // MARK: - Button Action
    @IBAction func startKYC(_ sender: UIButton) {
        print("🚀 Start KYC button tapped")
        launchHyperKYC()
    }

    // MARK: - HyperKYC Launch (Android-equivalent)
    func launchHyperKYC() {

        // Generate transactionId (same idea as Android)
        let transactionId = "ios_demo_" + UUID().uuidString

        print("🆔 Transaction ID:", transactionId)

        // Create HyperKYC config (frontend-only)
        let config = HyperKycConfig(
            appId: "", // add your appid
            appKey: "", // add your appkey
            workflowId: "", // add your workflow id
            transactionId: transactionId
        )

        // OPTIONAL but matching Android
        config.setInputs(inputs: [
            "name": "sample name"
        ])

        config.setUseLocation(shouldUse: false)
        config.setDefaultLangCode(language: "en")
        config.setUniqueId(uuid: "12345-abc")


        print("📦 HyperKYC Config ready")

        // Launch HyperKYC
        HyperKyc.launch(self, hyperKycConfig: config) { result in

            // ---- Result logging (same spirit as Android) ----
            print("🔔 KYC Status:", String(describing: result.status))
            print("📄 Transaction ID:", result.transactionId ?? "nil")
            print("📦 Details:", result.details)

            if let errorCode = result.errorCode {
                print("❌ Error Code:", errorCode)
            }

            if let errorMessage = result.errorMessage {
                print("❌ Error Message:", errorMessage)
            }

            if let latestModule = result.latestModule {
                print("📍 Latest Module:", latestModule)
            }
        }
    }
}
