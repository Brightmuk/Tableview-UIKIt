//
//  VideoCell.swift
//  Programmatic-ui
//
//  Created by Bright Mukonesi on 09/09/2025.
//

import UIKit

class VideoCell: UITableViewCell {
    
    var videoImageview =  UIImageView()
    var videoTitleLabel = UILabel()
    

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?){
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        addSubview(videoImageview)
        addSubview(videoTitleLabel)
        
        configureImageView()
        configureTitleLabel()
        
        setImageConstraints()
        setTitleLabelConstraints()
    }
    required init?(coder: NSCoder){
        fatalError("init(coder:) has not been implemented")
    }
    
    func set(video: Video){
        videoImageview.image = video.image
        videoTitleLabel.text = video.title
    }
    
    func configureImageView(){
        videoImageview.layer.cornerRadius = 10
        videoImageview.clipsToBounds = true
    }
    
    func configureTitleLabel(){
        videoTitleLabel.numberOfLines = 0
        videoTitleLabel.adjustsFontSizeToFitWidth = true
    }
    func setImageConstraints(){
        videoImageview.translatesAutoresizingMaskIntoConstraints = false
        videoImageview.centerYAnchor.constraint(equalTo: centerYAnchor).isActive = true
        videoImageview.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 12).isActive = true
        videoImageview.heightAnchor.constraint(equalToConstant: 80).isActive = true
        videoImageview.widthAnchor.constraint(equalTo: videoImageview.heightAnchor, multiplier: 16/9).isActive = true
    }
    
    func setTitleLabelConstraints(){
        videoTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        videoTitleLabel.centerYAnchor.constraint(equalTo: centerYAnchor).isActive = true
        videoTitleLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20).isActive = true
        videoTitleLabel.heightAnchor.constraint(equalToConstant: 80).isActive = true
        videoTitleLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -12).isActive = true
    }
    
}
