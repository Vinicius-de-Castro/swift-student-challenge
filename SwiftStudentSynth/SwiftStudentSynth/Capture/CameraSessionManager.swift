//
//  CameraSessionManager.swift
//  SwiftStudentSynth
//
//  Created by Vinicius Rodrigues de Castro on 03/12/26.
//

import AVFoundation
import Observation

enum CameraStatus: Equatable {
    case idle
    case unauthorized
    case running(fps: Int)
    case failed(String)
}

@Observable
class CameraSessionManager: NSObject, @unchecked Sendable {

    // MARK: - Propriedades

    let session = AVCaptureSession()
    private(set) var status: CameraStatus = .idle
    var onFrame: ((CMSampleBuffer, TimeInterval) -> Void)?

    private var isConfigured = false
    private var configuredFPS = 30
    private let sessionQueue = DispatchQueue(label: "com.swiftstudentsynth.camera.session", qos: .userInitiated)
    private let videoOutputQueue = DispatchQueue(label: "com.swiftstudentsynth.camera.videoOutput", qos: .userInteractive)

    // MARK: - API

    func start() {
        sessionQueue.async { [weak self] in
            self?.checkAuthorizationAndStart()
        }
    }

    func stop() {
        sessionQueue.async { [weak self] in
            guard let self, self.session.isRunning else { return }
            self.session.stopRunning()
            Task { @MainActor in
                self.status = .idle
            }
        }
    }

    // MARK: - Setup

    private func checkAuthorizationAndStart() {
        switch AVCaptureDevice.authorizationStatus(for: .video) {
        case .authorized:
            configureAndRunIfNeeded()
        case .notDetermined:
            AVCaptureDevice.requestAccess(for: .video) { [weak self] granted in
                guard let self else { return }
                self.sessionQueue.async {
                    if granted {
                        self.configureAndRunIfNeeded()
                    } else {
                        Task { @MainActor in
                            self.status = .unauthorized
                        }
                    }
                }
            }
        case .restricted, .denied:
            Task { @MainActor in self.status = .unauthorized }
        @unknown default:
            Task {
                @MainActor in self.status = .failed("Unknown camera status")
            }
        }
    }

    private func configureAndRunIfNeeded() {
        if !isConfigured {
            guard configureSession() else { return }
            isConfigured = true
        }

        if !session.isRunning {
            session.startRunning()
            Task { @MainActor in self.status = .running(fps: self.configuredFPS) }
        }
    }

    private func configureSession() -> Bool {
        session.beginConfiguration()
        defer { session.commitConfiguration() }

        if session.canSetSessionPreset(.hd1280x720) {
            session.sessionPreset = .hd1280x720
        }

        let deviceCamera: AVCaptureDevice?
        #if os(macOS)
        deviceCamera = AVCaptureDevice.default(for: .video)
        #else
        deviceCamera = AVCaptureDevice.default(.builtInWideAngleCamera, for: .video, position: .front)
        #endif

        guard let device = deviceCamera else {
            fail("No camera device found.")
            return false
        }

        do {
            let input = try AVCaptureDeviceInput(device: device)
            guard session.canAddInput(input) else {
                fail("Could not attach camera input.")
                return false
            }
            session.addInput(input)
        } catch {
            fail(error.localizedDescription)
            return false
        }

        let output = AVCaptureVideoDataOutput()
        output.alwaysDiscardsLateVideoFrames = true
        output.videoSettings = [
            kCVPixelBufferPixelFormatTypeKey as String: Int(kCVPixelFormatType_32BGRA)
        ]
        output.setSampleBufferDelegate(self, queue: videoOutputQueue)

        guard session.canAddOutput(output) else {
            fail("Could not attach camera output.")
            return false
        }
        session.addOutput(output)

        if let connection = output.connection(with: .video), connection.isVideoMirroringSupported {
            connection.isVideoMirrored = true
        }

        return true
    }

    private func fail(_ message: String) {
        Task { @MainActor in
            self.status = .failed(message)
        }
    }
}

// MARK: - Delegate

extension CameraSessionManager: AVCaptureVideoDataOutputSampleBufferDelegate {
    func captureOutput(
        _ output: AVCaptureOutput,
        didOutput sampleBuffer: CMSampleBuffer,
        from connection: AVCaptureConnection
    ) {
        let timestamp = CMSampleBufferGetPresentationTimeStamp(sampleBuffer).seconds
        onFrame?(sampleBuffer, timestamp)
    }
}
