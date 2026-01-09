import UIKit

final class PaywallViewController: UIViewController {
    
    // MARK: - UI
    
    private let logoImageView = UIImageView()
    private let titleLabel = UILabel()
    private let descriptionLabel = UILabel()
    
    private let scrollView = UIScrollView()
    private let tableImageView = UIImageView()
    
    private let tryNowButton = UIButton(type: .system)
    private let restoreButton = UIButton(type: .system)
    private let closeButton = UIButton(type: .system)
    
    private let termsButton = UIButton(type: .system)
    private let privacyButton = UIButton(type: .system)
    private let securedLabel = UILabel()
    
    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupLayout()
    }
    
    // MARK: - Setup UI
    
    private func setupUI() {
        view.backgroundColor = UIColor(hex: "#ECF1F9")
        
        // Logo
        logoImageView.image = UIImage(named: "logo 6")
        logoImageView.contentMode = .scaleAspectFit
        logoImageView.heightAnchor.constraint(equalToConstant: 80).isActive = true
        
        // Title
        titleLabel.text = LocalizedString.paywallTitle
        titleLabel.font = .systemFont(ofSize: 24, weight: .bold)
        titleLabel.textAlignment = .center
        titleLabel.numberOfLines = 0
        
        // Description
        let attr = NSMutableAttributedString(string: LocalizedString.paywallDescription)
        attr.addAttribute(.kern, value: -0.5, range: NSRange(location: 0, length: attr.length))
        descriptionLabel.attributedText = attr
        descriptionLabel.textAlignment = .center
        descriptionLabel.textColor = .secondaryLabel
        descriptionLabel.numberOfLines = 0
        
        // ScrollView
        scrollView.showsVerticalScrollIndicator = true
        
        tableImageView.image = UIImage(named: "Table")
        tableImageView.contentMode = .scaleAspectFit
        tableImageView.translatesAutoresizingMaskIntoConstraints = false
        
        scrollView.addSubview(tableImageView)
        
        NSLayoutConstraint.activate([
            tableImageView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            tableImageView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
            tableImageView.leadingAnchor.constraint(equalTo: scrollView.frameLayoutGuide.leadingAnchor),
            tableImageView.trailingAnchor.constraint(equalTo: scrollView.frameLayoutGuide.trailingAnchor),
            tableImageView.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor)
        ])
        
        // Try Now Button
        var config = UIButton.Configuration.filled()
        config.title = LocalizedString.paywallButtonTryNow
        config.baseBackgroundColor = .systemBlue
        config.baseForegroundColor = .white
        config.cornerStyle = .large
        config.contentInsets = NSDirectionalEdgeInsets(top: 18, leading: 16, bottom: 18, trailing: 16)
        
        tryNowButton.configuration = config
        tryNowButton.addTarget(self, action: #selector(tryNowTapped), for: .touchUpInside)
        
        let grayColor = UIColor(red: 100/255, green: 104/255, blue: 111/255, alpha: 1)
        
        closeButton.setTitle("✕", for: .normal)
        closeButton.addTarget(self, action: #selector(closeTapped), for: .touchUpInside)
        closeButton.setTitleColor(grayColor, for: .normal)
        
        restoreButton.setTitle(LocalizedString.paywallButtonRestore, for: .normal)
        restoreButton.addTarget(self, action: #selector(restoreTapped), for: .touchUpInside)
        
        termsButton.setTitle("Условия использования", for: .normal)
        termsButton.addTarget(self, action: #selector(termsTapped), for: .touchUpInside)
        termsButton.setTitleColor(grayColor, for: .normal)
        
        privacyButton.setTitle("Конфиденциальность", for: .normal)
        privacyButton.addTarget(self, action: #selector(privacyTapped), for: .touchUpInside)
        privacyButton.setTitleColor(grayColor, for: .normal)
        
        securedLabel.text = LocalizedString.paywallSecured
        securedLabel.font = .systemFont(ofSize: 12)
        securedLabel.textColor = .secondaryLabel
        securedLabel.textAlignment = .center
    }
    // MARK: - Layout
    
    private func setupLayout() {
        
        let topBar = UIStackView(arrangedSubviews: [
            restoreButton,
            UIView(),
            closeButton
        ])
        topBar.axis = .horizontal
        
        let mainStack = UIStackView(arrangedSubviews: [
            logoImageView,
            titleLabel,
            descriptionLabel,
            scrollView,
            tryNowButton
        ])
        mainStack.axis = .vertical
        mainStack.spacing = 16
        mainStack.translatesAutoresizingMaskIntoConstraints = false
        
        let bottomButtons = UIStackView(arrangedSubviews: [
            termsButton,
            privacyButton
        ])
        bottomButtons.axis = .horizontal
        bottomButtons.spacing = 12
        bottomButtons.distribution = .equalCentering
        
        let bottomStack = UIStackView(arrangedSubviews: [
            bottomButtons,
            securedLabel
        ])
        bottomStack.axis = .vertical
        bottomStack.spacing = 8
        
        let rootStack = UIStackView(arrangedSubviews: [
            topBar,
            mainStack,
            bottomStack
        ])
        rootStack.axis = .vertical
        rootStack.spacing = 24
        rootStack.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(rootStack)
        
        NSLayoutConstraint.activate([
            rootStack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            rootStack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            rootStack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
            rootStack.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -16),
            
            scrollView.heightAnchor.constraint(greaterThanOrEqualToConstant: 200)
        ])
    }
    
    // MARK: - Actions
    
    @objc private func tryNowTapped() {
        print("did tap Try Now")
    }
    
    @objc private func restoreTapped() {
        print("did tap Restore")
    }
    
    @objc private func closeTapped() {
        print("did tap Close")
        dismiss(animated: true, completion: nil)
    }
    
    @objc func termsTapped() {
        print("did tap Terms")
    }
    
    @objc func privacyTapped() {
        print("did tap Privacy")
    }
}
