//
//  MovieDetailCell.swift
//  SceneLog
//
//  Created by Metehan Gündüz on 11.11.2025.
//

import UIKit
import SDWebImage
class MovieDetailCell: UICollectionViewCell {
    @IBOutlet weak var castImage: UIImageView!
    
    @IBOutlet weak var castLabel: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        
        // Cast Label ayarları
        castLabel.numberOfLines = 2
        castLabel.font = UIFont.systemFont(ofSize: 12, weight: .medium)
        castLabel.textAlignment = .center
        
        // Cast Image ayarları
        castImage.layer.cornerRadius = 8
        castImage.clipsToBounds = true
        castImage.contentMode = .scaleAspectFill
    }
    override func prepareForReuse() {
           super.prepareForReuse()
           castImage.sd_cancelCurrentImageLoad()
           castImage.image = nil
           castLabel.text = nil
       }
}
