import Dispatch


public final class SpyLogWriter: LogWriterProtocol, @unchecked Sendable {
    private let queue = DispatchQueue(label: "SpyLogWriter")
    private var _capturedLogs: [CapturedLogEntry] = []
    public var capturedLogs: [CapturedLogEntry] {
        queue.sync { _capturedLogs }
    }
    
    public init() {}
    
    public func log(_ severity: LogSeverity, _ message: String) {
        queue.sync {
            _capturedLogs.append(CapturedLogEntry(severity: severity, message: message))
        }
    }
}
