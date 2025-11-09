//
//  FeedCell.swift
//  SceneLog
//
//  Created by Metehan Gündüz on 28.10.2025.
//

import UIKit

class FeedCell: UITableViewCell {
   
    @IBOutlet weak var containerView: UIView!
    
    @IBOutlet weak var usernameLabel: UILabel!
    
    @IBOutlet weak var cellimageView: UIImageView!
    @IBOutlet weak var subcontainerView: UIView!
    @IBOutlet weak var movieLabel: UILabel!
    
    @IBOutlet weak var commentLabel: UILabel!
    
    @IBOutlet weak var ratingLabel: UILabel!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setupUI()
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    override func layoutSubviews() {
         super.layoutSubviews()
         // Her cell arasında boşluk oluşturmak için inset
         

     }
    
    func setupUI(){
        containerView.backgroundColor = UIColor(white: 0.15, alpha: 1)
        containerView.clipsToBounds = true
        containerView.layer.cornerRadius = 10
        
        subcontainerView.backgroundColor = UIColor(white: 0.15, alpha: 1)
        subcontainerView.clipsToBounds = true
        subcontainerView.layer.cornerRadius = 10
        
        movieLabel.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        movieLabel.textColor = .gray
        
        
        
    }
}
