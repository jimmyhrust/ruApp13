import UIKit

struct OnboardingPage {
    let title: String
    let description: String
    let blurImageName: String?
    let contentImageName: String?
}

class OnboardingScrollViewController: UIViewController {
    
    var scrollView: UIScrollView!
    var contentView: UIView!
    var nextButton: UIButton!
    
    var pages: [OnboardingPage] = []
    var pageViews: [OnboardingPageView] = []
    var currentPageIndex = 0
    private var isProgrammaticScroll = false
    
    var onGetStartedTapped: (() -> Void)?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupPages()
        setupUI()
        setupScrollView()
    }
    
    func setupPages() {
        pages = [
            OnboardingPage(
                title: "",
                description: "",
                blurImageName: "blur_image_1",
                contentImageName: "content_image_1"
            ),
            OnboardingPage(
                title: "",
                description: "",
                blurImageName: "blur_image_2",
                contentImageName: "content_image_2"
            ),
            OnboardingPage(
                title: "",
                description: "",
                blurImageName: "blur_image_3",
                contentImageName: "content_image_3"
            ),
            OnboardingPage(
                title: "",
                description: "",
                blurImageName: "blur_image_4",
                contentImageName: "content_image_4"
            )
        ]
    }
    
    func setupUI() {
        view.backgroundColor = UIColor(hex: "#ECF1F9")
        
        // ScrollView
        scrollView = UIScrollView()
        scrollView.isPagingEnabled = true
        scrollView.showsHorizontalScrollIndicator = false
        scrollView.delegate = self
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrollView)
        
        contentView = UIView()
        contentView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.addSubview(contentView)
        
        // Next Button
        var buttonConfig = UIButton.Configuration.filled()
        buttonConfig.title = LocalizedString.onboardingButtonNext
        buttonConfig.baseBackgroundColor = .systemBlue
        buttonConfig.baseForegroundColor = .white
        buttonConfig.titleTextAttributesTransformer = UIConfigurationTextAttributesTransformer { incoming in
            var outgoing = incoming
            outgoing.font = .systemFont(ofSize: 16, weight: .semibold)
            return outgoing
        }
        
        nextButton = UIButton(configuration: buttonConfig)
        nextButton.translatesAutoresizingMaskIntoConstraints = false
        nextButton.addTarget(self, action: #selector(nextButtonTapped), for: .touchUpInside)
        view.addSubview(nextButton)
        
        // Constraints
        NSLayoutConstraint.activate([
            // ScrollView
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: nextButton.topAnchor, constant: -20),
            
            // Content View
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.heightAnchor.constraint(equalTo: scrollView.heightAnchor),
            
            // Next Button
            nextButton.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 20),
            nextButton.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -20),
            nextButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20),
            nextButton.heightAnchor.constraint(equalToConstant: 45)
        ])
    }
    
    func setupScrollView() {
        var previousView: UIView?
        
        for (index, page) in pages.enumerated() {
            let pageView = OnboardingPageView()
            pageView.configure(with: page)
            pageView.translatesAutoresizingMaskIntoConstraints = false
            contentView.addSubview(pageView)
            pageViews.append(pageView)
            
            // Constraints для каждой страницы
            NSLayoutConstraint.activate([
                pageView.topAnchor.constraint(equalTo: contentView.topAnchor),
                pageView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
                pageView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
                pageView.heightAnchor.constraint(equalTo: scrollView.heightAnchor)
            ])
            
            if let previous = previousView {
                pageView.leadingAnchor.constraint(equalTo: previous.trailingAnchor).isActive = true
            } else {
                pageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor).isActive = true
            }
            
            if index == pages.count - 1 {
                pageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor).isActive = true
            }
            
            previousView = pageView
        }
    }
    func updateUI() {
        let isLastPage = currentPageIndex == pages.count - 1
        nextButton.configuration?.title = isLastPage 
            ? LocalizedString.onboardingButtonGetStarted 
            : LocalizedString.onboardingButtonNext
    }
  
    @objc func nextButtonTapped() {
        print("did tap Next")
        
        guard currentPageIndex < pages.count - 1 else {
            onGetStartedTapped?()
            return
        }
        
        isProgrammaticScroll = true
        currentPageIndex += 1
        
        view.layoutIfNeeded()
        let pageWidth = scrollView.frame.width
        guard pageWidth > 0 else {
            isProgrammaticScroll = false
            currentPageIndex -= 1
            return
        }
        
        let offset = CGFloat(currentPageIndex) * pageWidth
        scrollView.setContentOffset(CGPoint(x: offset, y: 0), animated: true)
        updateUI()
    }
}

extension OnboardingScrollViewController: UIScrollViewDelegate {
    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
        updateCurrentPageIndex(from: scrollView)
    }
    
    func scrollViewDidEndScrollingAnimation(_ scrollView: UIScrollView) {
        guard !isProgrammaticScroll else {
            isProgrammaticScroll = false
            return
        }
        updateCurrentPageIndex(from: scrollView)
    }
    
    private func updateCurrentPageIndex(from scrollView: UIScrollView) {
        let pageWidth = scrollView.frame.width
        guard pageWidth > 0 else { return }
        
        let pageIndex = Int(round(scrollView.contentOffset.x / pageWidth))
        currentPageIndex = max(0, min(pageIndex, pages.count - 1))
        updateUI()
    }
}

class OnboardingPageView: UIView {
    
    var blurImageView: UIImageView!
    var contentImageView: UIImageView!
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }
    
    func setupUI() {
        backgroundColor = UIColor(hex: "#ECF1F9")
        
        // Blur Image
        blurImageView = UIImageView()
        blurImageView.contentMode = .scaleAspectFit
        blurImageView.translatesAutoresizingMaskIntoConstraints = false
        addSubview(blurImageView)
        
        //Text + Pages
        contentImageView = UIImageView()
        contentImageView.contentMode = .scaleAspectFit
        contentImageView.translatesAutoresizingMaskIntoConstraints = false
        addSubview(contentImageView)
        
        NSLayoutConstraint.activate([
            blurImageView.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor, constant: 88),
            blurImageView.centerXAnchor.constraint(equalTo: centerXAnchor),
            blurImageView.widthAnchor.constraint(equalToConstant: 390),
            blurImageView.heightAnchor.constraint(equalToConstant: 418),
            
            //Text + Pages
            contentImageView.topAnchor.constraint(equalTo: blurImageView.bottomAnchor),
            contentImageView.centerXAnchor.constraint(equalTo: centerXAnchor),
            contentImageView.widthAnchor.constraint(equalToConstant: 350),
            contentImageView.heightAnchor.constraint(equalToConstant: 151)
        ])
    }
    
    func configure(with page: OnboardingPage) {
        blurImageView.image = page.blurImageName.flatMap { UIImage(named: $0) }
        blurImageView.isHidden = page.blurImageName == nil
        
        contentImageView.image = page.contentImageName.flatMap { UIImage(named: $0) }
        contentImageView.isHidden = page.contentImageName == nil
    }
}

extension UIColor {
    convenience init?(hex: String) {
        let cleanedHex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        let length = cleanedHex.count
        
        var int = UInt64()
        guard Scanner(string: cleanedHex).scanHexInt64(&int) else { return nil }

        let a, r, g, b: UInt64

        switch length {
        case 3:
            a = 255
            r = (int >> 8 & 0xF) * 17
            g = (int >> 4 & 0xF) * 17
            b = (int & 0xF) * 17
        case 6:
            a = 255
            r = (int >> 16) & 0xFF
            g = (int >> 8) & 0xFF
            b = int & 0xFF
        case 8:
            a = (int >> 24) & 0xFF
            r = (int >> 16) & 0xFF
            g = (int >> 8) & 0xFF
            b = int & 0xFF
        default:
            return nil
        }

        self.init(
            red: CGFloat(r) / 255,
            green: CGFloat(g) / 255,
            blue: CGFloat(b) / 255,
            alpha: CGFloat(a) / 255
        )
    }
}
