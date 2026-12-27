import Foundation


public enum ConsoleLogWriter {
    public static let stderr = FileLogWriter(writeTo: FileHandle.standardError, encoding: .utf8)
}
