import Capacitor
import UIKit

@objc(FileOpenerPlugin)
public class FileOpenerPlugin: CAPPlugin, UIDocumentInteractionControllerDelegate, CAPBridgedPlugin {
    public let identifier = "FileOpenerPlugin"
    public let jsName = "FileOpener"
    public let pluginMethods: [CAPPluginMethod] = [
        CAPPluginMethod(name: "open", returnType: CAPPluginReturnPromise)
    ]

    private var interaction: UIDocumentInteractionController?
    private var previewCall: CAPPluginCall?
    private weak var presenter: UIViewController?

    @objc func open(_ call: CAPPluginCall) {
        guard let path = call.getString("filePath"), !path.isEmpty else {
            call.reject("Must provide a filePath", "2")
            return
        }
        let url = Self.localURL(path)
        guard FileManager.default.fileExists(atPath: url.path) else {
            call.reject("File does not exist", "9")
            return
        }

        let type: String?
        if let mime = call.getString("contentType"), !mime.isEmpty {
            type = MimeTypeConverter.mimeToUti(mime)
        } else if !url.pathExtension.isEmpty {
            type = MimeTypeConverter.fileExtensionToUti(url.pathExtension)
        } else {
            call.reject("Failed to determine the file type because extension is missing", "2")
            return
        }
        guard let uti = type else {
            call.reject("Failed to determine type of the file to open", "10")
            return
        }
        DispatchQueue.main.async {
            self.present(url, uti: uti, call: call)
        }
    }

    static func localURL(_ path: String) -> URL {
        if let url = URL(string: path), url.isFileURL {
            return url
        }
        return URL(fileURLWithPath: path)
    }

    static func anchor(_ position: JSObject?, in bounds: CGRect) -> CGRect {
        guard let pointX = position?["x"] as? NSNumber, let pointY = position?["y"] as? NSNumber,
              pointX.doubleValue.isFinite, pointY.doubleValue.isFinite else {
            return CGRect(x: bounds.midX, y: bounds.midY, width: 0, height: 0)
        }
        return CGRect(x: min(max(pointX.doubleValue, bounds.minX), bounds.maxX - 1),
                      y: min(max(pointY.doubleValue, bounds.minY), bounds.maxY - 1),
                      width: 1, height: 1)
    }

    private func present(_ url: URL, uti: String, call: CAPPluginCall) {
        guard let bridgeController = bridge?.viewController, let window = bridgeController.view.window else {
            call.reject("Internal error. View not found!", "1")
            return
        }
        var host = window.rootViewController ?? bridgeController
        while let next = host.presentedViewController, next !== host {
            guard !next.isBeingDismissed else {
                call.reject("A presentation is being dismissed", "8")
                return
            }
            host = next
        }
        guard interaction == nil, !host.isBeingDismissed, let view = host.viewIfLoaded else {
            call.reject("A file is already being presented", "8")
            return
        }

        let controller = UIDocumentInteractionController(url: url)
        controller.uti = uti
        controller.delegate = self
        interaction = controller
        presenter = host
        if call.getBool("openWithDefault") ?? true {
            previewCall = call
            if !controller.presentPreview(animated: true) {
                clearInteraction()
                call.reject("Failed to open the file preview", "8")
            }
            return
        }

        let isPad = UIDevice.current.userInterfaceIdiom == .pad
        let position = call.getObject("chooserPosition")
        let rect = isPad ? Self.anchor(position, in: view.bounds) : view.bounds
        if isPad && position == nil {
            let sheet = UIActivityViewController(activityItems: [url], applicationActivities: nil)
            sheet.popoverPresentationController?.permittedArrowDirections = []
            sheet.popoverPresentationController?.sourceView = view
            sheet.popoverPresentationController?.sourceRect = rect
            sheet.completionWithItemsHandler = { [weak self] _, _, _, _ in self?.clearInteraction() }
            host.present(sheet, animated: true)
        } else if !controller.presentOpenInMenu(from: rect, in: view, animated: true) {
            clearInteraction()
            call.reject("Failed to open the file preview", "8")
            return
        }
        call.resolve()
    }

    private func clearInteraction() {
        interaction = nil
        presenter = nil
        previewCall = nil
    }

    public func documentInteractionControllerViewControllerForPreview(
        _ controller: UIDocumentInteractionController
    ) -> UIViewController {
        presenter ?? bridge?.viewController ?? UIViewController()
    }

    public func documentInteractionControllerDidEndPreview(_ controller: UIDocumentInteractionController) {
        guard controller === interaction else { return }
        let call = previewCall
        clearInteraction()
        call?.resolve()
    }

    public func documentInteractionControllerDidDismissOpenInMenu(_ controller: UIDocumentInteractionController) {
        if controller === interaction { clearInteraction() }
    }
}
