//
//  ScrollableLabelView.swift
//  Gemini_Interview_Faraz
//
//  Created by Faraz Khan on 12/11/25.
//

import UIKit

final class ScrollableLabel: UIScrollView {

    private(set) var label: UILabel
    
    override init(frame: CGRect) {
        self.label = UILabel()
        super.init(frame: frame)
        configureUI()
    }

    required init?(coder: NSCoder) {
        self.label = UILabel()
        super.init(coder: coder)
        configureUI()
    }

    convenience init(label: UILabel) {
        self.init(frame: .zero)
        self.label.removeFromSuperview()
        self.label = label
        addLabelToScrollView()
    }

    private func configureUI() {
        showsHorizontalScrollIndicator = false
        showsVerticalScrollIndicator = false
        bounces = true
        clipsToBounds = true
        
        addLabelToScrollView()
    }

    private func addLabelToScrollView() {
        addSubview(label)
        label.translatesAutoresizingMaskIntoConstraints = false
        label.numberOfLines = 1

        NSLayoutConstraint.activate([
            label.leadingAnchor.constraint(equalTo: contentLayoutGuide.leadingAnchor),
            label.trailingAnchor.constraint(equalTo: contentLayoutGuide.trailingAnchor),
            label.topAnchor.constraint(equalTo: contentLayoutGuide.topAnchor),
            label.bottomAnchor.constraint(equalTo: contentLayoutGuide.bottomAnchor),
            
            // Keep height fixed to scroll view's visible height
            label.heightAnchor.constraint(equalTo: frameLayoutGuide.heightAnchor)
        ])
    }
    
    func setText(_ text: String) {
        label.text = text
        layoutIfNeeded()
        updateContentSize()
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        updateContentSize()
    }

    private func updateContentSize() {
        // Let the label size itself
        label.sizeToFit()
        contentSize = CGSize(width: label.frame.width, height: bounds.height)
    }
}

