import UIKit

class SplashViewController: UIViewController {
    
    @IBOutlet weak var cloudImageView: UIImageView?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupUI()
        startPulseAnimation()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) { [weak self] in
            self?.showOnboarding()
        }
    }
    
    func setupUI() {
        if cloudImageView == nil {
            setupUIProgrammatically()
        }
    }
    
    func setupUIProgrammatically() {
        view.backgroundColor = .systemBackground

        let imageView = UIImageView()
        imageView.image = UIImage(named: "logo")
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(imageView)
        self.cloudImageView = imageView

        NSLayoutConstraint.activate([
            imageView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            imageView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            imageView.widthAnchor.constraint(equalToConstant: 240),
            imageView.heightAnchor.constraint(equalToConstant: 240)
        ])
    }
    
    private func startPulseAnimation() {
        guard let imageView = cloudImageView else { return }
        
        UIView.animate(
            withDuration: 1.2,
            delay: 0,
            options: [.autoreverse, .repeat, .allowUserInteraction],
            animations: {
                imageView.transform = CGAffineTransform(scaleX: 1.1, y: 1.1)
            },
            completion: nil
        )
    }

    
    func showOnboarding() {
        let onboardingFlow = OnboardingFlowController()
        onboardingFlow.modalPresentationStyle = .fullScreen
        present(onboardingFlow, animated: false, completion: nil)
    }
}

