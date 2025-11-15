//
//  ContentView.swift
//  SwiftUIVidPlayer
//
//  Created by Aleck David Holly on 2025-11-15.
//

import SwiftUI
import AVKit

struct ContentView: View {
    let path = Bundle.main.path(forResource: "sound2", ofType:"mp4")
    
    
    var body: some View {
        let player = AVPlayer(url: URL(fileURLWithPath: path!))
        
        VideoPlayerViewRepresentable(player: player)
            .frame(maxWidth: .infinity)
            .aspectRatio(contentMode: .fit)
            .onAppear {
                setupAudioSession()
            }
        
    }
    
    func setupAudioSession() {
        do {
            let session = AVAudioSession.sharedInstance()
            try session.setCategory(.playback, mode: .default, options: [])
            try session.setActive(true)
        } catch {
            print("Failed to set up audio session: \(error)")
        }
    }
}

struct VideoPlayerViewRepresentable: UIViewControllerRepresentable {
    let player: AVPlayer
    
    func makeUIViewController(context: Context) -> AVPlayerViewController {
        let playerVC = AVPlayerViewController()
        playerVC.showsPlaybackControls = true
        playerVC.entersFullScreenWhenPlaybackBegins = true
        playerVC.allowsPictureInPicturePlayback = true
        playerVC.canStartPictureInPictureAutomaticallyFromInline = true
        playerVC.player = player
        playerVC.delegate = context.coordinator
        playerVC.player?.play()
        
        return playerVC
    }
    
    func updateUIViewController(_ uiViewController: AVPlayerViewController, context: Context) {
        
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator()
    }
    
    class Coordinator: NSObject, AVPlayerViewControllerDelegate {
        
    }
}

#Preview {
    ContentView()
}
