import UIKit

class OnboardingViewController: UIViewController, UIPageViewControllerDataSource, UIPageViewControllerDelegate {
    func pageViewController(_ pageViewController: UIPageViewController, viewControllerBefore viewController: UIViewController) -> UIViewController? {
        guard let currentVC = viewController as? OnboardingPageContentViewController,
              let currentIndex = pages.firstIndex(where: { $0 === currentVC }),
              currentIndex > 0 else {
            return nil
        }
        return pages[currentIndex - 1]
    }
    
    func pageViewController(
        _ pageViewController: UIPageViewController,
        viewControllerAfter viewController: UIViewController
    ) -> UIViewController? {
        guard let currentVC = viewController as? OnboardingPageContentViewController,
              let currentIndex = pages.firstIndex(where: { $0 === currentVC }),
              currentIndex < pages.count - 1 else {
            return nil
        }
        return pages[currentIndex + 1]
    }
    
    @IBOutlet weak var pageControl: UIPageControl?
    @IBOutlet weak var nextButton: UIButton?
    @IBOutlet weak var containerView: UIView?
    
    var pageViewController: UIPageViewController!
    var pages: [OnboardingPageContentViewController] = []
    var currentPageIndex = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
    
        setupPageViewController()
        setupPages()
        updateUI()
    }
    
    func setupUIProgrammatically() {
        let container = UIView()
        container.translatesAutoresizingMaskIntoConstraints = false
        container.backgroundColor = .systemBackground
        view.addSubview(container)
        self.containerView = container
        
        let pageControl = UIPageControl()
        pageControl.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(pageControl)
        self.pageControl = pageControl
        
        var buttonConfig = UIButton.Configuration.filled()
        buttonConfig.title = "Next"
        buttonConfig.baseBackgroundColor = .systemBlue
        buttonConfig.baseForegroundColor = .white
        buttonConfig.titleTextAttributesTransformer = UIConfigurationTextAttributesTransformer { incoming in
            var outgoing = incoming
            outgoing.font = .systemFont(ofSize: 16, weight: .semibold)
            return outgoing
        }
        
        let button = UIButton(configuration: buttonConfig)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: #selector(nextButtonTapped(_:)), for: .touchUpInside)
        view.addSubview(button)
        self.nextButton = button
        
        NSLayoutConstraint.activate([
            container.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            container.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor),
            container.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor),
            
            pageControl.topAnchor.constraint(equalTo: container.bottomAnchor, constant: 20),
            pageControl.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            button.topAnchor.constraint(equalTo: pageControl.bottomAnchor, constant: 10),
            button.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 20),
            button.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -20),
            button.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -10),
            button.heightAnchor.constraint(equalToConstant: 45)
        ])
    }
    
    func setupPageViewController() {
        guard let containerView = containerView else { return }
        
        pageViewController = UIPageViewController(transitionStyle: .scroll, navigationOrientation: .horizontal, options: nil)
        pageViewController.dataSource = self
        pageViewController.delegate = self
        
        addChild(pageViewController)
        containerView.addSubview(pageViewController.view)
        pageViewController.view.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            pageViewController.view.topAnchor.constraint(equalTo: containerView.topAnchor),
            pageViewController.view.leadingAnchor.constraint(equalTo: containerView.leadingAnchor),
            pageViewController.view.trailingAnchor.constraint(equalTo: containerView.trailingAnchor),
            pageViewController.view.bottomAnchor.constraint(equalTo: containerView.bottomAnchor)
        ])
        pageViewController.didMove(toParent: self)
        pageViewController.view.subviews
                .compactMap { $0 as? UIScrollView }
                .first?
                .isScrollEnabled = true
    }
    
    func setupPages() {
        guard pageViewController != nil else { return }
        
        let page1 = OnboardingPageContentViewController()
        page1.titleText = "Grant access to all applications and services"
        page1.descriptionText = "VPN allows access to all internet services, regardless of your location."
        page1.imageName = "Text + Pages"
        page1.index = 0
        
        let page2 = OnboardingPageContentViewController()
        page2.titleText = "Thousands of stable and high-speed servers"
        page2.descriptionText = "Connect to reliable servers around the world and enjoy high speeds without limits."
        page2.imageName = "Text + Pages2"
        page2.index = 1
        
        let page3 = OnboardingPageContentViewController()
        page3.titleText = "Complete anonymity and data protection"
        page3.descriptionText = "Your online actions remain confidential. We do not keep logs and protect traffic through encryption."
        page3.imageName = "Text + Pages3"
        page3.index = 2
        
        let page4 = OnboardingPageContentViewController()
        page4.titleText = "Pick your favorite apps to configure protocol"
        page4.descriptionText = "If you pick your most used apps, we can pick the best VPN config for optimal speed"
        page4.imageName = "Text + Pages4"
        page4.index = 3
        
        pages = [page1, page2, page3, page4]
        
        if let firstPage = pages.first {
            pageViewController.setViewControllers([firstPage], direction: .forward, animated: false, completion: nil)
        }
    }
    
    func updateUI() {
        guard let pageControl = pageControl, let nextButton = nextButton else { return }
        
        pageControl.numberOfPages = pages.count
        pageControl.currentPage = currentPageIndex
        
        if currentPageIndex == pages.count - 1 {
            nextButton.configuration?.title = "Get Started"
        } else {
            nextButton.configuration?.title = "Next"
        }
    }
    

    @IBAction func nextButtonTapped(_ sender: UIButton) {
        if currentPageIndex < pages.count - 1 {
            goToNextPage()
        } else {
            showFinalScreen()
        }
    }
    private func goToNextPage() {
        currentPageIndex += 1
        let nextPage = pages[currentPageIndex]
        pageViewController.setViewControllers([nextPage], direction: .forward, animated: true)
        updateUI()
    }
    
    private func showFinalScreen() {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let vc = storyboard.instantiateViewController(withIdentifier: "PaywallViewController")
        vc.modalPresentationStyle = .fullScreen
        present(vc, animated: true)
    }
    
    // MARK: - UIPageViewControllerDelegate
    func pageViewController(
        _ pageViewController: UIPageViewController,
        didFinishAnimating finished: Bool,
        previousViewControllers: [UIViewController],
        transitionCompleted completed: Bool
    ) {
        guard completed,
              let currentVC = pageViewController.viewControllers?.first as? OnboardingPageContentViewController,
              let newIndex = pages.firstIndex(where: { $0 === currentVC }) else {
            return
        }
        currentPageIndex = newIndex
        updateUI()
    }
}

