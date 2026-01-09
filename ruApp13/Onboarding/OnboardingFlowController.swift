import UIKit

class OnboardingFlowController: UIViewController {
    
    var onboardingScroll: OnboardingScrollViewController!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = UIColor(hex: "#ECF1F9")
        setupOnboarding()
    }
    
    func setupOnboarding() {
        onboardingScroll = OnboardingScrollViewController()

        onboardingScroll.onGetStartedTapped = { [weak self] in
            self?.showPaywall()
        }

        addChild(onboardingScroll)
        view.addSubview(onboardingScroll.view)
        onboardingScroll.view.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            onboardingScroll.view.topAnchor.constraint(equalTo: view.topAnchor),
            onboardingScroll.view.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            onboardingScroll.view.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            onboardingScroll.view.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
        onboardingScroll.didMove(toParent: self)
    }

    
    func showPaywall() {
        let paywallVC = PaywallViewController()
        paywallVC.modalPresentationStyle = .fullScreen
        present(paywallVC, animated: false, completion: nil)
    }
}

