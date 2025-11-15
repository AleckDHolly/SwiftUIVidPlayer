//
//  MainView.swift
//  SwiftUIVidPlayer
//
//  Created by Aleck David Holly on 2025-11-15.
//

import SwiftUI

struct MainView: View {
    @State private var showVideo: Bool = false
    @State private var showNonCustomVideo: Bool = false
    
    var body: some View {
        VStack {
            Button {
                showVideo.toggle()
            } label: {
                Text("Custom Video View")
            }
            
            Button {
                showNonCustomVideo.toggle()
            } label: {
                Text("Non Custom Video View")
            }
        }
        .fullScreenCover(isPresented: $showVideo) {
            ContentView()
        }
        .fullScreenCover(isPresented: $showNonCustomVideo) {
            ContentView()
        }
    }
}

#Preview {
    MainView()
}
