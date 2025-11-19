import UIKit
import FirebaseAuth

class ProfileVC: UIViewController {

    @IBOutlet weak var profileImage: UIImageView!
    @IBOutlet weak var profileNameLabel: UILabel!
    @IBOutlet weak var mailLabel: UILabel!

    private let viewModel = ProfileViewModel()

    override func viewDidLoad() {
        super.viewDidLoad()

        setupUI()
        bindViewModel()
        viewModel.loadUser()
    }

    private func setupUI() {
        profileImage.layer.cornerRadius = 8
        profileImage.clipsToBounds = true
        profileImage.image = UIImage(systemName: "person.crop.circle.fill")
        profileImage.tintColor = .gray
    }

    private func bindViewModel() {
        viewModel.onUserLoaded = { [weak self] in
            guard let self = self else { return }
            DispatchQueue.main.async {
                self.profileNameLabel.text = self.viewModel.displayName
                self.mailLabel.text = self.viewModel.email
            }
        }
    }

    @IBAction func logoutClicked(_ sender: Any) {
        do {
            try Auth.auth().signOut()
            performSegue(withIdentifier: "toLoginScreen", sender: nil)
        } catch {
            print("Logout error:", error.localizedDescription)
        }
    }
}
