//
//  VideoPlayerView.swift
//  Africa
//
//  Created by Murad on 9/16/25.
//

import SwiftUI
import AVKit

struct VideoPlayerView: View {
    // MARK: PROPERTIES
    
    var videoSelected: String
    var videoTitle: String
    
    // MARK: BODY
    var body: some View {
        VStack {
            VideoPlayer(player: playVideo(fileName: videoSelected, fileformat: "mp4")) {
                // Text(videoTitle)
            }.overlay(
                Image("logo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 32,height: 32)
                ,alignment: .topTrailing
            )
        }// Vstack
        .accentColor(.accentColor)
        .navigationBarTitle(videoTitle,displayMode: .inline)
    }
}
// MARK: PREVIEW
#Preview {
    NavigationView {
        VideoPlayerView(videoSelected: "lion", videoTitle: "lion")
    }
}
