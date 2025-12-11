//
//  GeminiAudioPlayerView.swift
//  Gemini_Interview_Faraz
//
//  Created by Faraz Khan on 12/10/25.
//

import UIKit
import AVFoundation

final class MiniGeminiAudioPlayerView: UIView {
    private var state: PlaybackState = .idle
    // MARK: - UI Elements
    private let albumImageView: UIImageView = {
        let imageView = UIImageView()
        let noArtworkImage = UIImage(systemName: "music.note")
        imageView.image = noArtworkImage
        imageView.tintColor = .gray
        imageView.backgroundColor = UIColor(red: 0, green: 0, blue: 0, alpha: 0.4)
        imageView.layer.cornerRadius = 4
        imageView.clipsToBounds = true
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
    
    private let titleLabel: ScrollableLabel = {
        let myLabel: UILabel = {
            let label = UILabel()
            label.text = "Not Playing"
            label.font = UIFont(name: "GoogleSans-Medium", size: 24)
            label.textColor = .white
            label.lineBreakMode = .byTruncatingTail
            return label
        }()
        
        return ScrollableLabel(label: myLabel)
    }()
    
    private let subtitleLabel: ScrollableLabel = {
        let myLabel: UILabel = {
            let label = UILabel()
            label.text = "iPhone"
            label.font = UIFont(name: "GoogleSans-Regular", size: 16)
            label.textColor = UIColor(white: 1, alpha: 0.7)
            label.lineBreakMode = .byTruncatingTail
            return label
        }()
        
        return ScrollableLabel(label: myLabel)
    }()
    
    private let playerProgressView: AudioPlayerProgressView = {
        let view = AudioPlayerProgressView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    // MARK: - Control Buttons
    private let playPauseButton: UIButton = {
        let button = UIButton(type: .system)
        button.tintColor = .Gemini.buttonWhite
        button.setImage(UIImage(systemName: "play.fill"), for: .normal)
        button.backgroundColor = .Gemini.playPauseButton
        button.layer.cornerRadius = 36
        button.clipsToBounds = true
        return button
    }()
    
    private let prevButton: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(UIImage.Gemini.backtrack, for: .normal)
        button.tintColor = .Gemini.buttonWhite
        return button
    }()
    
    private let forwardButton: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(UIImage.Gemini.skipForward, for: .normal)
        button.tintColor = .Gemini.buttonWhite
        return button
    }()
    
    private let likeButton: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(UIImage.Gemini.favorite, for: .normal)
        button.tintColor = .Gemini.buttonWhite
        return button
    }()
    
    private let repeatButton: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(UIImage.Gemini.repeatTrack, for: .normal)
        button.tintColor = .Gemini.buttonWhite
        return button
    }()
    
    // MARK: - StackViews
    private let albumArtAndTextStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.spacing = 16
        stackView.alignment = .center
        return stackView
    }()
    
    private let controlsStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.spacing = 24
        stackView.alignment = .center
        stackView.distribution = .equalSpacing
        stackView.layoutMargins = UIEdgeInsets(top: 0, left: 52, bottom: 0, right: 52)
        stackView.isLayoutMarginsRelativeArrangement = true
        return stackView
    }()
    
    private let durationSliderStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.spacing = 8
        return stackView
    }()
    
    private let containerStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.spacing = 15
        stackView.translatesAutoresizingMaskIntoConstraints = false
        return stackView
    }()
    
    private let artistTextStack: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        return stack
    }()

    // MARK: - AudioPlayer Init
    
    var tracks: [AudioTrack] = []
    private let player = AVPlayer()
    private var timeObserver: Any?
    private var currTrackIndex = 0
    
    // MARK: - Init
    
    init(tracks: [AudioTrack]) {
        super.init(frame: .zero)
        self.tracks = tracks
        configureUI()
        setupButtons()
        observePlayerTime()
        setupAVNotificationCenterObserver()
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        configureUI()
        setupButtons()
        observePlayerTime()
        setupAVNotificationCenterObserver()
    }
    
    deinit {
        removeTimeObserver()
        NotificationCenter.default.removeObserver(self, name: .AVPlayerItemDidPlayToEndTime, object: nil)
    }
    
    required init?(coder: NSCoder) { fatalError() }
    
    private func setupAVNotificationCenterObserver() {
        NotificationCenter.default.addObserver(self,
                                               selector: #selector(playerDidFinishPlaying),
                                               name: .AVPlayerItemDidPlayToEndTime,
                                               object: player.currentItem)
    }

    // MARK: - UI Setup
    
    private func configureUI() {
        backgroundColor = UIColor.Gemini.background
        layer.cornerRadius = 16
        
        artistTextStack.addArrangedSubviews([titleLabel, subtitleLabel])
        
        albumArtAndTextStackView.addArrangedSubviews([albumImageView, artistTextStack])
        
        controlsStackView.addArrangedSubviews([
            repeatButton, prevButton, playPauseButton, forwardButton, likeButton
        ])
        
        containerStackView.addArrangedSubviews([
            albumArtAndTextStackView,
            playerProgressView,
            controlsStackView
        ])
        
        addSubview(containerStackView)
        
        addConstraints([
            widthAnchor.constraint(equalToConstant: 480),
            heightAnchor.constraint(equalToConstant: 297),
            
            containerStackView.topAnchor.constraint(equalTo: topAnchor, constant: 32),
            containerStackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 32),
            containerStackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -32),
            containerStackView.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -32),
            
            albumImageView.widthAnchor.constraint(equalToConstant: 88),
            albumImageView.heightAnchor.constraint(equalToConstant: 88),
            
            playPauseButton.widthAnchor.constraint(equalToConstant: 72),
            playPauseButton.heightAnchor.constraint(equalToConstant: 72),
            
            likeButton.widthAnchor.constraint(equalToConstant: 36),
            likeButton.heightAnchor.constraint(equalToConstant: 36),
            
            forwardButton.widthAnchor.constraint(equalToConstant: 36),
            forwardButton.heightAnchor.constraint(equalToConstant: 36),
            
            prevButton.widthAnchor.constraint(equalToConstant: 36),
            prevButton.heightAnchor.constraint(equalToConstant: 36),
            
            repeatButton.widthAnchor.constraint(equalToConstant: 36),
            repeatButton.heightAnchor.constraint(equalToConstant: 36),
        ])
    }
    
    private func setupButtons() {
        playPauseButton.addTarget(self, action: #selector(togglePlay), for: .touchUpInside)
        prevButton.addTarget(self, action: #selector(prevTrack), for: .touchUpInside)
        forwardButton.addTarget(self, action: #selector(nextTrack), for: .touchUpInside)
        likeButton.addTarget(self, action: #selector(toggleLike), for: .touchUpInside)
        repeatButton.addTarget(self, action: #selector(toggleRepeat), for: .touchUpInside)
        playerProgressView.slider.addTarget(self, action: #selector(sliderChanged(_:)), for: .valueChanged)
        playerProgressView.slider.addTarget(self, action: #selector(sliderScrubbing(_:)), for: .touchDown)
    }
    
    // MARK: - Player Logic - Should be using MVVM
    
    @objc private func togglePlay() {
        if state == .idle {
            state = .paused
            loadInitialTrack()
        }
        player.rate == 0 ? player.play() : player.pause()
        state = player.rate == 0 ? .playing : .paused
        
        let image = player.rate == 0 ? UIImage(systemName: "play.fill") : UIImage.Gemini.pause
        playPauseButton.setImage(image, for: .normal)
    }

    @objc private func prevTrack() {
        DispatchQueue.global(qos: .background).async { [weak self] in
            self?.reverseTrack()
        }
    }
    @objc private func nextTrack() {
        DispatchQueue.global(qos: .background).async { [weak self] in
            self?.advanceTrack()
        }
    }
    
    @objc private func toggleLike() {
        UIView.animate(withDuration: 0.15) { [weak self] in
            guard let self = self else { return }
            let image = self.tracks[self.currTrackIndex].isLiked ? UIImage.Gemini.favorite : UIImage(systemName: "heart.fill")
            self.tracks[self.currTrackIndex].isLiked.toggle()
            self.likeButton.setImage(image, for: .normal)
        }
    }
    
    @objc private func toggleRepeat() {
        UIView.animate(withDuration: 0.10) { [weak self] in
            guard let self = self else { return }
            let color = self.tracks[self.currTrackIndex].onRepeat ? UIColor.Gemini.buttonWhite : UIColor.systemGreen
            self.tracks[self.currTrackIndex].onRepeat.toggle()
            self.repeatButton.tintColor = color
        }
    }
    
    @objc private func sliderScrubbing(_ sender: UISlider) {
        // NOTE: Important, remove time observer and re-add once slider is done
        removeTimeObserver()
        print("slider moving started")
        
    }
    
    private func removeTimeObserver() {
        if let observer = timeObserver {
            player.removeTimeObserver(observer)
            timeObserver = nil
        }
    }
    
    @objc private func sliderChanged(_ sender: UISlider) {
        print("slider moving ending")
        DispatchQueue.global(qos: .userInitiated).sync { [weak self] in
            guard let self = self else { return }
            let seekToTime = self.seek(to: sender.value)
            self.player.seek(to: seekToTime) { [weak self] _ in
                self?.observePlayerTime()
            }
        }
    }
    
    private func observePlayerTime() {
        let preferredTimeScale = CMTime(seconds: 0.25, preferredTimescale: 600)
        timeObserver = player.addPeriodicTimeObserver(forInterval: preferredTimeScale, queue: .main)
        { [weak self] currentTime in
            guard let self else { return }
            guard let item = player.currentItem else { return }
            
            let current = currentTime.seconds
            let duration = item.duration.seconds
            
            if duration > 0 {
                playerProgressView.slider.value = Float(current / duration)
                playerProgressView.currentTimeLabel.text = current.timeFormat()
                playerProgressView.durationLabel.text = duration.timeFormat()
            }
        }
    }
}

extension MiniGeminiAudioPlayerView {
    // MARK - Player Functions
    private func loadInitialTrack() {
        player.replaceCurrentItem(with: tracks[0].avPlayerItem)
        updateCurrentTrackInfo(trackIndex: 0)
    }
    
    private func advanceTrack() {
        currTrackIndex = currTrackIndex+1 < tracks.count ? currTrackIndex+1 : 0
        player.currentItem?.seek(to: CMTime.zero, completionHandler: nil)
        player.replaceCurrentItem(with: tracks[currTrackIndex].avPlayerItem)
        updateCurrentTrackInfo(trackIndex: currTrackIndex)
    }
    
    private func reverseTrack() {
        currTrackIndex = currTrackIndex-1 >= 0 ? currTrackIndex-1 : tracks.count - 1
        player.currentItem?.seek(to: CMTime.zero, completionHandler: nil)
        player.replaceCurrentItem(with: tracks[currTrackIndex].avPlayerItem)
        updateCurrentTrackInfo(trackIndex: currTrackIndex)
    }
    
    private func seek(to: Float) -> CMTime {
        guard let duration = player.currentItem?.duration.seconds,
              duration.isFinite, duration > 0 else { return .zero }

        let target = Double(to) * duration
        let time = CMTime(seconds: target, preferredTimescale: 600)
        return time
    }
    
    private func updateCurrentTrackInfo(trackIndex: Int) {
        DispatchQueue.main.async { [weak self] in
            guard let self = self else { return }
            let track = self.tracks[currTrackIndex]
            self.titleLabel.setText(track.title)
            self.subtitleLabel.setText(track.artist)
            self.albumImageView.image = track.artwork
            self.likeButton.setImage(!self.tracks[self.currTrackIndex].isLiked ? UIImage.Gemini.favorite : UIImage(systemName: "heart.fill"),
                                     for: .normal)
            self.repeatButton.tintColor = !self.tracks[self.currTrackIndex].onRepeat ? UIColor.Gemini.buttonWhite : UIColor.systemGreen
        }
    }
}

extension MiniGeminiAudioPlayerView {
    @objc private func playerDidFinishPlaying(notification: Notification) {
        if let playerItem = notification.object as? AVPlayerItem, playerItem == player.currentItem {
            print("Song finished playing..........")
            
            if tracks[currTrackIndex].onRepeat {
                player.seek(to: CMTime.zero)
                player.play()
            }
            else {
                //advance over to the next song
                advanceTrack()
                player.play()
            }
        }
    }
}

fileprivate extension Double {
    func timeFormat() -> String {
        guard self.isFinite else { return "0:00" }
        let m = Int(self) / 60
        let s = Int(self) % 60
        return String(format: "%d:%02d", m, s)
    }
}

fileprivate extension UIStackView {
    func addArrangedSubviews(_ subviews: [UIView]) {
        for view in subviews {
            addArrangedSubview(view)
        }
    }
}
