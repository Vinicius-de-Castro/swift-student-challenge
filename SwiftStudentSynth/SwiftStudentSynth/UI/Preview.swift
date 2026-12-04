//
//  Preview.swift
//  SwiftStudentSynth
//
//  Created by Vinicius Rodrigues de Castro on 03/12/26.
//

import SwiftUI

struct Preview: View {
    
    @State private var cameraManager = CameraSessionManager()
    
    var body: some View {
        CameraPreviewView(session: cameraManager.session, status: cameraManager.status)
            .onAppear {
                cameraManager.start()
            }
            .onDisappear {
                cameraManager.stop()
            }
    }
}
