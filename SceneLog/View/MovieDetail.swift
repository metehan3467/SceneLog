//
//  MovieDetail.swift
//  SceneLog
//
//  Created by Metehan Gündüz on 9.11.2025.
//

import UIKit

class MovieDetail: UIViewController {

    @IBOutlet weak var detailPoster: UIImageView!
    
    @IBOutlet weak var detailMovieName: UILabel!
    
    
    @IBOutlet weak var durationLabel: UILabel!
    
    
    @IBOutlet weak var releaseYearLabel: UILabel!
    
    
    
    @IBOutlet weak var movieTypeLabel: NSLayoutConstraint!
    
    @IBOutlet weak var rateLabel: UILabel!
    
    @IBOutlet weak var storylineTitle: UILabel!
    
    @IBOutlet weak var descriptionLabel: UILabel!
    
    
    @IBOutlet weak var castingTitle: UILabel!
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
    @IBAction func playTrailerClicked(_ sender: Any) {
    }
    

    
    @IBAction func addToListClicked(_ sender: Any) {
    }
    
    
    

}
