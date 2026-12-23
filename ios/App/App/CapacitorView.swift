import SwiftUI
import Capacitor

public struct CapacitorView: UIViewControllerRepresentable {
    public func makeUIViewController(context: Context) -> CAPBridgeViewController {
        let bridgeViewController = CAPBridgeViewController()
        bridgeViewController.loadViewIfNeeded()
        // With `ios.contentInset`, Capacitor paints the status bar and home indicator strips in the system background.
        // The page colour there makes the screen look like one surface.
        bridgeViewController.webView?.scrollView.backgroundColor = UIColor(named: "PageBackground")
        return bridgeViewController
    }

    public func updateUIViewController(_ vc: CAPBridgeViewController, context: Context) {}
}
