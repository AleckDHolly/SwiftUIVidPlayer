//
//  NotCustomVideoView.swift
//  SwiftUIVidPlayer
//
//  Created by Aleck David Holly on 2025-11-15.
//

import SwiftUI
import AVKit

struct NotCustomVideoView: View {
    let path = Bundle.main.path(forResource: "sound2", ofType:"mp4")
    
    var body: some View {
        let player = AVPlayer(url: URL(fileURLWithPath: path!))
        
        VideoPlayer(player: player) 
    }
}

#Preview {
    NotCustomVideoView()
}
