//
//  ViewController.swift
//  Gemini_Interview_Faraz
//
//  Created by Faraz Khan on 12/10/25.
//

import UIKit
import AVFoundation

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        // NOTE: I am only using preview since this is a product demo!
    }

}

#Preview {
    
    func sampleTracks() -> [AudioTrack] {
        let sampleMusicURL: URL = .init(string: "https://inaudio.org/wp-content/uploads/2023/09/MokkaMusic-Titanium-watermark.mp3")!
        
        let sampleMusicURL2: URL = .init(string: "https://inaudio.org/wp-content/uploads/2023/05/Infraction-Stand-Up-pr.mp3")!
        
        let sampleMusicURL3: URL = .init(string: "https://inaudio.org/wp-content/uploads/2023/07/Oddvision-Media-Infraction-Music-Asian-Beat.mp3")!
        
        let sampleMusic: AVPlayerItem = .init(url: sampleMusicURL)
        let sampleMusic2: AVPlayerItem = .init(url: sampleMusicURL2)
        let sampleMusic3: AVPlayerItem = .init(url: sampleMusicURL3)
        
        let track1 = AudioTrack(title: "Blah Blah Blah (feat. 3OH!3", artist: "Kesha", album: "TiK ToK", artwork: UIImage(named: "kesha")!, avPlayerItem: sampleMusic)
        
        let track2 = AudioTrack(title: "Brain Stew", artist: "Green Day", album: "Garten Party", artwork: UIImage(named: "greenday")!, avPlayerItem: sampleMusic2)
        
        let track3 = AudioTrack(title: "Black Friday (Pretty Like The Sun) ", artist: "Lost Frequencies, Tom Odell, Poppy Baskcomb", album: "", artwork: UIImage(named: "blackfriday")!, avPlayerItem: sampleMusic3)
        
        return [track1, track2, track3]
    }
    
    let view = MiniGeminiAudioPlayerView(tracks: sampleTracks())
    return view
}

