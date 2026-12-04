//
//  CameraPreviewView.swift
//  SwiftStudentSynth
//
//  Created by Vinicius Rodrigues de Castro on 04/12/26.
//

import SwiftUI
import AVFoundation

struct CameraPreviewView: NSViewRepresentable {
    let session: AVCaptureSession
    
    let status: CameraStatus
    
    func makeNSView(context: Context) -> some NSView {
        let view = NSView()
        let previewLayer = AVCaptureVideoPreviewLayer(session: session)
        previewLayer.videoGravity = .resizeAspectFill
        
        if let connection = previewLayer.connection, connection.isVideoMirroringSupported {
            connection.automaticallyAdjustsVideoMirroring = false
            connection.isVideoMirrored = true
        }
        
        #if os(macOS)
        view.layer = previewLayer
        view.wantsLayer = true
        #endif
        
        return view
    }
    func updateNSView(_ nsView: NSViewType, context: Context) {
        guard let previewLayer = nsView.layer as? AVCaptureVideoPreviewLayer else { return }
        if let connection = previewLayer.connection, connection.isVideoMirroringSupported {
            connection.automaticallyAdjustsVideoMirroring = false
            connection.isVideoMirrored = true
        }
    }
}
