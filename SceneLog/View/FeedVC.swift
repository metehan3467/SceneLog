//
//  FeedVC.swift
//  SceneLog
//
//  Created by Metehan Gündüz on 27.10.2025.
//

import UIKit

class FeedVC: UIViewController, UITableViewDataSource, UITableViewDelegate {
    

    @IBOutlet weak var feedTable: UITableView!
    
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        feedTable.delegate = self
        feedTable.dataSource = self
        feedTable.separatorStyle = .none
        view.backgroundColor = UIColor(white: 0.08, alpha: 1)
        feedTable.backgroundColor = UIColor(white: 0.08, alpha: 1)
        

    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 5
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = feedTable.dequeueReusableCell(withIdentifier: "Cell", for: indexPath) as! FeedCell
       
        cell.backgroundColor = UIColor(white: 0.08, alpha: 1)
        cell.usernameLabel.text = "Username"
        cell.commentLabel.text = "Comment"
        cell.cellimageView.image = UIImage(named: "harry")
        
        return cell
        
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 290
    }


}
