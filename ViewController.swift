import UIKit

class ViewController: UIViewController {
    
    // MARK: - Outlets
    @IBOutlet weak var titleLabel: UILabel?
    @IBOutlet weak var actionButton: UIButton?
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        setupNavigation()
    }
    
    // MARK: - UI Setup
    private func setupUI() {
        view.backgroundColor = .systemBackground
        titleLabel?.text = "Welcome to My App"
        titleLabel?.textAlignment = .center
        titleLabel?.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        
        actionButton?.setTitle("Tap Me", for: .normal)
        actionButton?.backgroundColor = .systemBlue
        actionButton?.setTitleColor(.white, for: .normal)
        actionButton?.layer.cornerRadius = 8
    }
    
    private func setupNavigation() {
        title = "Home"
        navigationController?.navigationBar.prefersLargeTitles = true
    }
    
    // MARK: - Actions
    @IBAction func actionButtonTapped(_ sender: UIButton) {
        let alert = UIAlertController(title: "Hello!", message: "Button tapped successfully!", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
    
    // MARK: - Helper Methods
    private func performAction() {
        // Add any additional functionality here
        print("Performing action in ViewController")
    }
}