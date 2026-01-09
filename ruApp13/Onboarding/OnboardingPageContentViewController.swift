import UIKit

class OnboardingPageContentViewController: UIViewController {
    
    @objc dynamic var pageIndex: Int = 0
    
    var index: Int {
        get { pageIndex }
        set { pageIndex = newValue }
    }
    var titleText: String = ""
    var descriptionText: String = ""
    var imageName: String?
    
    @IBOutlet weak var titleLabel: UILabel?
    @IBOutlet weak var descriptionLabel: UILabel?
    @IBOutlet weak var contentImageView: UIImageView?
    @IBOutlet weak var contentView: UIView?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        if titleLabel == nil {
            setupUIProgrammatically()
        } else {
            updateUI()
        }
    }
    
    func setupUIProgrammatically() {
        view.backgroundColor = .systemBackground
        
        // Title Label
        let title = UILabel()
        title.text = titleText
        title.font = .systemFont(ofSize: 24, weight: .bold)
        title.textAlignment = .center
        title.numberOfLines = 0
        title.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(title)
        self.titleLabel = title
        
        // Description Label
        let description = UILabel()
        description.text = descriptionText
        description.font = .systemFont(ofSize: 16, weight: .regular)
        description.textAlignment = .center
        description.numberOfLines = 0
        description.textColor = .secondaryLabel
        description.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(description)
        self.descriptionLabel = description
        
        // Image View
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        if let imageName = imageName {
            imageView.image = UIImage(named: imageName)
        }
        imageView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(imageView)
        self.contentImageView = imageView
        
        // Constraints
        NSLayoutConstraint.activate([
            title.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 40),
            title.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            title.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            description.topAnchor.constraint(equalTo: title.bottomAnchor, constant: 16),
            description.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            description.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            imageView.topAnchor.constraint(equalTo: description.bottomAnchor, constant: 40),
            imageView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            imageView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            imageView.bottomAnchor.constraint(lessThanOrEqualTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -100)
        ])
        
        updateUI()
    }
    
    func updateUI() {
        titleLabel?.text = titleText
        descriptionLabel?.text = descriptionText
        if let imageName = imageName {
            contentImageView?.image = UIImage(named: imageName)
        }
    }
}

