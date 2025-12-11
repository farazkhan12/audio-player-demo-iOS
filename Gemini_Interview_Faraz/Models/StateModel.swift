//
//  StateModel.swift
//  Gemini_Interview_Faraz
//
//  Created by Faraz Khan on 12/11/25.
//

import Foundation
import UIKit
import AVFoundation

enum PlaybackState {
    case idle
    case playing
    case paused
}

struct AudioTrack {
    let title: String
    let artist: String
    let album: String
    let artwork: UIImage
    let avPlayerItem: AVPlayerItem
    var isLiked: Bool
    var onRepeat: Bool
    
    init(title: String, artist: String, album: String, artwork: UIImage, avPlayerItem: AVPlayerItem, isLiked: Bool = false, onRepeat: Bool = false) {
        self.title = title
        self.artist = artist
        self.album = album
        self.artwork = artwork
        self.avPlayerItem = avPlayerItem
        self.isLiked = isLiked
        self.onRepeat = onRepeat
    }
}
