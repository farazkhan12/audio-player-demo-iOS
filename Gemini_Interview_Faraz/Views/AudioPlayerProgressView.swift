//
//  AudioPlayerProgressView.swift
//  Gemini_Interview_Faraz
//
//  Created by Faraz Khan on 12/11/25.
//

import Foundation
import UIKit
import AVFoundation

final class AudioPlayerProgressView: UIView {
    let slider: UISlider = {
        let slider = UISlider()
        slider.minimumTrackTintColor = .white
        slider.maximumTrackTintColor = UIColor.Gemini.barSecondary
        let sliderImageConfig = UIImage.SymbolConfiguration(pointSize: 12, weight: .regular)
        let sliderImage = UIImage(systemName: "circle.fill", withConfiguration: sliderImageConfig)
        slider.setThumbImage(sliderImage, for: .normal)
        slider.setThumbImage(sliderImage, for: .highlighted)
        slider.tintColor = .white
        slider.translatesAutoresizingMaskIntoConstraints = false
        slider.isContinuous = false //only emits event when someones done sliding!
        return slider
    }()
    
    let currentTimeLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont(name: "GoogleSans-Regular", size: 12)
        label.textColor = UIColor.Gemini.timeLabelText
        label.text = "--:--"
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    let durationLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont(name: "GoogleSans-Regular", size: 12)
        label.textColor = UIColor.Gemini.timeLabelText
        label.text = "--:--"
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        configureUI()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        configureUI()
    }

    private func configureUI() {
        backgroundColor = .clear

        addSubview(slider)
        addSubview(currentTimeLabel)
        addSubview(durationLabel)

        addConstraints([
            slider.topAnchor.constraint(equalTo: topAnchor, constant: 16),
            slider.leadingAnchor.constraint(equalTo: leadingAnchor),
            slider.trailingAnchor.constraint(equalTo: trailingAnchor),

            currentTimeLabel.leadingAnchor.constraint(equalTo: slider.leadingAnchor),
            currentTimeLabel.topAnchor.constraint(equalTo: slider.bottomAnchor, constant: 8),

            durationLabel.trailingAnchor.constraint(equalTo: slider.trailingAnchor),
            durationLabel.centerYAnchor.constraint(equalTo: currentTimeLabel.centerYAnchor),
            
            durationLabel.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }
}
