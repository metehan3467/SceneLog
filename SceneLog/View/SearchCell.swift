//
//  SearchCell.swift
//  SceneLog
//
//  Created by Metehan Gündüz on 28.10.2025.
//

import UIKit

class SearchCell: UICollectionViewCell {
    
    @IBOutlet weak var popularImage: UIImageView!
    
    @IBOutlet weak var popularMovie: UILabel!

   
    override func layoutSubviews() {
        super.layoutSubviews()
        popularImage.layer.cornerRadius = 10
        popularImage.clipsToBounds = true
    }
    
}
