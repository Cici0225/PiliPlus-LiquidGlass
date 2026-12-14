import Flutter
import QuartzCore
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  /// 常驻 CADisplayLink：请求 ProMotion 120Hz 刷新率。
  /// 设备不支持时系统自动回退到其最高刷新率。
  private var highRefreshRateDisplayLink: CADisplayLink?

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    application.applicationSupportsShakeToEdit = false // Disable shake to undo
    enableHighRefreshRate()
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "PipPlugin") {
      PipPlugin.register(with: registrar)
    }
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "LiquidGlassPlugin") {
      LiquidGlassPlugin.register(with: registrar)
    }
  }

  private func enableHighRefreshRate() {
    let displayLink = CADisplayLink(target: self, selector: #selector(displayLinkTick(_:)))
    displayLink.preferredFrameRateRange = CAFrameRateRange(
      minimum: 80,
      maximum: 120,
      preferred: 120
    )
    displayLink.add(to: .main, forMode: .common)
    highRefreshRateDisplayLink = displayLink
  }

  @objc private func displayLinkTick(_ displayLink: CADisplayLink) {}
}
