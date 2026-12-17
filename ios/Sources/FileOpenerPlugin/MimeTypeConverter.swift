import UniformTypeIdentifiers

public struct MimeTypeConverter {
    public static func mimeToUti(_ mimeType: String) -> String? {
        UTType(mimeType: mimeType)?.identifier
    }

    public static func fileExtensionToUti(_ ext: String) -> String? {
        UTType(filenameExtension: ext)?.identifier
    }
}
