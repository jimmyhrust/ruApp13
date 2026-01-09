import UIKit

class OnboardingPageScrollViewController: UIViewController {

    private var scrollView: UIScrollView!
    private var contentView: UIView!
    private var nextButton: UIButton!

    private var pages: [OnboardingPage] = []
    private var pageViews: [OnboardingPageView] = []
    private var currentPageIndex = 0

    var onGetStartedTapped: (() -> Void)?

    // MARK: - Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = UIColor(hex: "#ECF1F9")
        setupPages()
        setupUI()
        setupScrollView()
        updateUI()
    }

    // MARK: - Настройка страниц
    private func setupPages() {
        pages = [
            OnboardingPage(title: "", description: "", blurImageName: "blur_image_1", contentImageName: "content_image_1"),
            OnboardingPage(title: "", description: "", blurImageName: "blur_image_2", contentImageName: "content_image_2"),
            OnboardingPage(title: "", description: "", blurImageName: "blur_image_3", contentImageName: "content_image_3"),
            OnboardingPage(title: "", description: "", blurImageName: "blur_image_4", contentImageName: "content_image_4")
        ]
    }

    // MARK: - Настройка UI
    private func setupUI() {
        // ScrollView
        scrollView = UIScrollView()
        scrollView.isPagingEnabled = true
        scrollView.showsHorizontalScrollIndicator = false
        scrollView.delegate = self
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrollView)

        // ContentView
        contentView = UIView()
        contentView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.addSubview(contentView)

        // Next Button
        nextButton = UIButton(type: .system)
        nextButton.setTitle("Next", for: .normal)
        nextButton.backgroundColor = .systemBlue
        nextButton.setTitleColor(.white, for: .normal)
        nextButton.titleLabel?.font = .systemFont(ofSize: 16, weight: .semibold)
        nextButton.layer.cornerRadius = 10
        nextButton.addTarget(self, action: #selector(nextButtonTapped), for: .touchUpInside)
        nextButton.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(nextButton)

        // Constraints
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: nextButton.topAnchor, constant: -20),

            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.heightAnchor.constraint(equalTo: scrollView.heightAnchor),

            nextButton.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 20),
            nextButton.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -20),
            nextButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20),
            nextButton.heightAnchor.constraint(equalToConstant: 45)
        ])
    }

    // MARK: - Настройка страниц внутри ScrollView
    private func setupScrollView() {
        var previousView: UIView?

        for (index, page) in pages.enumerated() {
            let pageView = OnboardingPageView()
            pageView.configure(with: page)
            pageView.translatesAutoresizingMaskIntoConstraints = false
            contentView.addSubview(pageView)
            pageViews.append(pageView)

            NSLayoutConstraint.activate([
                pageView.topAnchor.constraint(equalTo: contentView.topAnchor),
                pageView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
                pageView.widthAnchor.constraint(equalTo: scrollView.widthAnchor)
            ])

            if let previous = previousView {
                pageView.leadingAnchor.constraint(equalTo: previous.trailingAnchor).isActive = true
            } else {
                pageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor).isActive = true
            }

            previousView = pageView
        }

        previousView?.trailingAnchor.constraint(equalTo: contentView.trailingAnchor).isActive = true
    }

    // MARK: - Обновление кнопки
    private func updateUI() {
        let isLastPage = currentPageIndex == pages.count - 1
        animateButtonForPageChange(isLastPage: isLastPage)
    }

    private func animateButtonForPageChange(isLastPage: Bool) {
        let newTitle = isLastPage ? "Get Started" : "Next"
        UIView.animate(withDuration: 0.25, animations: {
            self.nextButton.alpha = 0
            self.nextButton.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
        }) { _ in
            self.nextButton.setTitle(newTitle, for: .normal)
            UIView.animate(withDuration: 0.25) {
                self.nextButton.alpha = 1
                self.nextButton.transform = .identity
            }
        }
    }

    // MARK: - Действие кнопки
    @objc private func nextButtonTapped() {
        guard currentPageIndex < pages.count - 1 else {
            onGetStartedTapped?()
            return
        }
        
        currentPageIndex += 1
        view.layoutIfNeeded()
        let pageWidth = scrollView.frame.width
        guard pageWidth > 0 else { return }
        
        let offset = CGFloat(currentPageIndex) * pageWidth
        scrollView.setContentOffset(CGPoint(x: offset, y: 0), animated: true)
        updateUI()
    }
}

// MARK: - UIScrollViewDelegate
extension OnboardingPageScrollViewController: UIScrollViewDelegate {
    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
        let pageWidth = scrollView.frame.width
        guard pageWidth > 0 else { return }
        
        let pageIndex = Int(round(scrollView.contentOffset.x / pageWidth))
        currentPageIndex = max(0, min(pageIndex, pages.count - 1))
        updateUI()
    }
}
