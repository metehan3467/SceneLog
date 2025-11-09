//
//  PostVC.swift
//  SceneLog
//
//  Created by Metehan Gündüz on 9.11.2025.
//

import UIKit

class PostVC: UIViewController {
    @IBOutlet weak var searchPostMovie: UITextField!
    
    @IBOutlet weak var postImage: UIImageView!
   
    @IBOutlet weak var postMovieLabel: UILabel!
    
    @IBOutlet weak var rateBar: UISlider!
    
    @IBOutlet weak var postComment: UITextView!
    
    
    
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    

    @IBAction func postClicked(_ sender: Any) {
    }
    

}
