import SwiftUI
import AVFoundation
import Capacitor

public struct CapacitorView: UIViewControllerRepresentable {
    public func makeUIViewController(context: Context) -> CAPBridgeViewController {
        SaydamBridgeViewController()
    }

    public func updateUIViewController(_ vc: CAPBridgeViewController, context: Context) {}
}

// WebView saydam: sayfa ve kapak resmi cizilene kadar altta acilis gorseli (Splash) gorunur, arada pembe/duz renk bir an belirmez
final class SaydamBridgeViewController: CAPBridgeViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .clear
        webView?.isOpaque = false
        webView?.backgroundColor = .clear
        webView?.scrollView.backgroundColor = .clear
    }

    // Tam ekran reklam kapaninca bu ekran yeniden gorunur: reklam SDK'sinin kapattigi ses oturumu geri acilir, yoksa oyunun muzigi sessiz kalabiliyor
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            let ses = AVAudioSession.sharedInstance()
            try? ses.setCategory(.ambient, mode: .default)
            try? ses.setActive(true)
        }
    }
}
