//
//  GeminiColors.swift
//  Gemini_Interview_Faraz
//
//  Created by Faraz Khan on 12/10/25.
//

import Foundation
import UIKit

extension UIColor {
    enum Gemini {
        static let background = UIColor(red: 46.0/255.0, green: 50.0/255.0, blue: 64.0/255.0, alpha: 1)
        static let playPauseButton = UIColor(red: 0.0/255.0, green: 74.0/255.0, blue: 119.0/255.0, alpha: 1)
        static let buttonWhite = UIColor(white: 242.0/255.0, alpha: 1.0)
        static let bar = UIColor(red: 150.0/255.0, green: 152.0/255.0, blue: 159.0/255.0, alpha: 1)
        static let barSecondary = UIColor(red: 88.0/255.0, green: 91.0/255.0, blue: 102.0/255.0, alpha: 1)
        static let timeLabelText = UIColor(white: 1.0, alpha: 0.7)
    }
}

extension UIImage {
    enum Gemini {
        static let backtrack = UIImage(named: "backtrack")
        static let pause = UIImage(named: "pause")
        static let favorite = UIImage(named: "favorite")
        static let repeatTrack = UIImage(named: "repeat")
        static let skipForward = UIImage(named: "skipforward")
    }
}
