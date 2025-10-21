//
//  ViewController.swift
//  Prebid_CocoaPods_StoryBoard
//
//  Created by Aleksei Grachev on 13/04/25.
//

import UIKit
import PrebidMobile
import GoogleMobileAds
import VeonPrebidMobileGAMEventHandlers

class ViewController: UIViewController {
    
    // MARK: - UI Components
    private let topBannerContainer = UIView() // Container for top banner
    private let tableView = UITableView()
    private let cellIdentifier = "CustomCell"
    private let bannerCellIdentifier = "BannerCell"
    
    // MARK: - Banner Properties
    private var tableViewSimpleBannerView: PrebidMobile.BannerView? // Simple Banner for tableView
    private var tableViewRenderBannerView: PrebidMobile.BannerView? // Render Banner for tableView
    private var topBannerView: PrebidMobile.BannerView?   // Top banner above tableView
    
    private var prebidBannerView: PrebidMobile.BannerView?
    
    // MARK: - Sample Data
    private let sampleData: [(imageName: String, title: String, description: String)] = [
        ("photo", "Beautiful Landscape", "Amazing view of mountains and lakes during sunset with perfect lighting conditions for photography."),
        ("mountain.2", "Mountain Adventure", "Hiking in the high mountains with challenging trails and breathtaking views from the summit."),
        ("building.2", "City Architecture", "Modern skyscrapers and historical buildings creating unique urban cityscape."),
        ("leaf", "Nature Walk", "Peaceful forest path in autumn with colorful leaves and fresh air."),
        ("beach.umbrella", "Beach Vacation", "Sunny tropical beach with white sand, palm trees, and crystal clear blue water."),
        ("building.columns", "Cultural Heritage", "Historical monuments and ancient architecture representing rich cultural history."),
        ("pawprint", "Wildlife Safari", "Animals in their natural habitat including lions, elephants, and giraffes."),
        ("fork.knife", "Food Journey", "Delicious cuisine from around the world with exotic flavors and ingredients."),
        ("clock", "Historical Sites", "Ancient ruins and archaeological sites telling stories from past civilizations."),
        ("sparkles", "Technology Innovation", "Latest gadgets and technological advancements shaping our future."),
        ("sportscourt", "Sports Action", "Exciting moments from various sports including football, basketball, and tennis."),
        ("paintpalette", "Art Gallery", "Beautiful paintings and sculptures from famous artists worldwide."),
        ("music.note", "Music Festival", "Live performances and concerts with amazing atmosphere and sound quality."),
        ("laptopcomputer", "Digital World", "Modern computing devices and digital solutions for everyday life."),
        ("tshirt", "Fashion Style", "Trendy outfits and accessories from latest fashion shows and designers.")
    ]
    
    // MARK: - View Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
     //   setupTopBanner()
    }
    
    // MARK: - UI Setup
    private func setupNavigationBar() {
        title = "Photo Gallery"
        navigationController?.navigationBar.prefersLargeTitles = true
    }
    
    private func setupUI() {
        setupNavigationBar()
    //    setupTopBannerContainer()
        setupTableView()
        setupConstraints()
    }
    
    private func setupTopBannerContainer() {
      //  topBannerContainer.backgroundColor = .systemGray6.withAlphaComponent(0.1)
        topBannerContainer.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(topBannerContainer)
    }
    
    private func setupTableView() {
        // Configure table view
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: cellIdentifier)
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: bannerCellIdentifier)
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.separatorStyle = .singleLine
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 80
        
        // Add table view to view hierarchy
        view.addSubview(tableView)
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            // Top banner container
//            topBannerContainer.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
//            topBannerContainer.leadingAnchor.constraint(equalTo: view.leadingAnchor),
//            topBannerContainer.trailingAnchor.constraint(equalTo: view.trailingAnchor),
//            topBannerContainer.heightAnchor.constraint(equalToConstant: 116), // 100 + 16 padding
            
            // Table view - below banner
            tableView.topAnchor.constraint(equalTo: view.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    // MARK: - Top Banner (Above table)
    private func setupTopBanner() {
        let adSize = CGSize(width: 300, height: 100)
        let eventHandler = GAMBannerEventHandler(adUnitID: "_/23081467975/beeline_uzbekistan_android/beeline_uz_android_universal_320x50_test2",
                                                 //adUnitID: "empty",
                                                 validGADAdSizes: [AdSizeBanner].map(nsValue))
        topBannerView = BannerView(frame: CGRect(origin: .zero, size: adSize),
                                   configID: "toffee_home_all_300x100",
                                   //                                                   configID: "beeline_uz_android_universal_320x50_test2",
                                   adSize: adSize,
                                   eventHandler: eventHandler)
        if let topBannerView {
            topBannerView.delegate = self
            topBannerView.adFormat = .banner
            topBannerView.translatesAutoresizingMaskIntoConstraints = false
            
            // Add banner to container
            topBannerContainer.addSubview(topBannerView)
            
            // Setup constraints for banner inside container
            NSLayoutConstraint.activate([
                topBannerView.centerXAnchor.constraint(equalTo: topBannerContainer.centerXAnchor),
                topBannerView.centerYAnchor.constraint(equalTo: topBannerContainer.centerYAnchor),
                topBannerView.heightAnchor.constraint(equalToConstant: 100),
                topBannerView.widthAnchor.constraint(equalToConstant: 300)
            ])
            
            topBannerView.loadAd()
        }
        
        // Add loading indicator
        let activityIndicator = UIActivityIndicatorView(style: .medium)
        activityIndicator.translatesAutoresizingMaskIntoConstraints = false
        activityIndicator.color = .systemBlue
        activityIndicator.startAnimating()
        activityIndicator.tag = 1001 // For later removal
        topBannerContainer.addSubview(activityIndicator)
        
        NSLayoutConstraint.activate([
            activityIndicator.centerXAnchor.constraint(equalTo: topBannerContainer.centerXAnchor),
            activityIndicator.centerYAnchor.constraint(equalTo: topBannerContainer.centerYAnchor)
        ])
        
        // Automatically remove indicator after 5 seconds
        DispatchQueue.main.asyncAfter(deadline: .now() + 5.0) {
            activityIndicator.stopAnimating()
            activityIndicator.removeFromSuperview()
        }
    }
    
    // MARK: - Banner Management
    private func removeBanners() {
        if let tableViewSimpleBannerView {
            tableViewSimpleBannerView.removeFromSuperview()
            self.tableViewSimpleBannerView = nil
        }
        
        if let tableViewRenderBannerView {
            tableViewRenderBannerView.removeFromSuperview()
            self.tableViewRenderBannerView = nil
        }
        
        if let topBannerView = topBannerView {
            topBannerView.removeFromSuperview()
            self.topBannerView = nil
        }
    }
    
    // MARK: - Table View Banner Methods
    private func setupTableViewSimpleBanner(in cell: UITableViewCell) {
        // Clear previous banner
        tableViewSimpleBannerView?.removeFromSuperview()
        tableViewSimpleBannerView = nil
        
        let adSize = CGSize(width: 300, height: 100)
            
        tableViewSimpleBannerView = BannerView(
            frame: CGRect(
                origin: .zero,
                size: adSize
            ),
            configID: "toffee_home_all_300x100",
            adSize: adSize
        )
        
        // 2. Configure the BannerView
        tableViewSimpleBannerView?.delegate = self
        tableViewSimpleBannerView?.adFormat = .banner
        tableViewSimpleBannerView?.translatesAutoresizingMaskIntoConstraints = false
        
        // Add Prebid banner view to the app UI
        if let tableViewSimpleBannerView {
            cell.contentView.addSubview(tableViewSimpleBannerView)
            
            // Setup constraints
            NSLayoutConstraint.activate([
                tableViewSimpleBannerView.leadingAnchor.constraint(equalTo: cell.contentView.leadingAnchor, constant: 16),
                tableViewSimpleBannerView.trailingAnchor.constraint(equalTo: cell.contentView.trailingAnchor, constant: -16),
                tableViewSimpleBannerView.topAnchor.constraint(equalTo: cell.contentView.topAnchor, constant: 8),
                tableViewSimpleBannerView.bottomAnchor.constraint(equalTo: cell.contentView.bottomAnchor, constant: -8),
            //    tableViewSimpleBannerView.heightAnchor.constraint(equalToConstant: 100)
            ])
        }
        
        // 3. Load the banner ad
        tableViewSimpleBannerView?.loadAd()
        
        // Add loading indicator
        let activityIndicator = UIActivityIndicatorView(style: .medium)
        activityIndicator.translatesAutoresizingMaskIntoConstraints = false
        activityIndicator.color = .systemBlue
        activityIndicator.startAnimating()
        cell.contentView.addSubview(activityIndicator)
        
        NSLayoutConstraint.activate([
            activityIndicator.centerXAnchor.constraint(equalTo: cell.contentView.centerXAnchor),
            activityIndicator.centerYAnchor.constraint(equalTo: cell.contentView.centerYAnchor)
        ])
        
        // Remove indicator after loading (will be done in delegate)
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
            activityIndicator.stopAnimating()
            activityIndicator.removeFromSuperview()
        }
    }
    
    private func setupTableViewRenderBanner(in cell: UITableViewCell) {
        // Clear previous banner
        tableViewRenderBannerView?.removeFromSuperview()
        tableViewRenderBannerView = nil
        
        let adSize = CGSize(width: 300, height: 100)
        let eventHandler = GAMBannerEventHandler(adUnitID: "_/23081467975/beeline_uzbekistan_android/beeline_uz_android_universal_320x50_test2",
                                                 //adUnitID: "empty",
                                                 validGADAdSizes: [AdSizeBanner].map(nsValue))
        tableViewRenderBannerView = BannerView(frame: CGRect(origin: .zero, size: adSize),
                                               configID: "toffee_home_all_300x100",
                                               //                                                   configID: "beeline_uz_android_universal_320x50_test2",
                                               adSize: adSize,
                                               eventHandler: eventHandler)

    //    guard let bannerView = tableViewRenderBannerView else { return }
        if let tableViewRenderBannerView{
            
            tableViewRenderBannerView.delegate = self
            tableViewRenderBannerView.adFormat = .banner
            tableViewRenderBannerView.translatesAutoresizingMaskIntoConstraints = false
            
            // Add banner to cell
            cell.contentView.addSubview(tableViewRenderBannerView)
            
            // Setup constraints
            NSLayoutConstraint.activate([
                tableViewRenderBannerView.leadingAnchor.constraint(equalTo: cell.contentView.leadingAnchor, constant: 16),
                tableViewRenderBannerView.trailingAnchor.constraint(equalTo: cell.contentView.trailingAnchor, constant: -16),
                tableViewRenderBannerView.topAnchor.constraint(equalTo: cell.contentView.topAnchor, constant: 8),
                tableViewRenderBannerView.bottomAnchor.constraint(equalTo: cell.contentView.bottomAnchor, constant: -8),
            //    tableViewRenderBannerView.heightAnchor.constraint(equalToConstant: 100)
            ])
        }

        // Load ad
            tableViewRenderBannerView?.loadAd()
        
        // Add loading indicator
        let activityIndicator = UIActivityIndicatorView(style: .medium)
        activityIndicator.translatesAutoresizingMaskIntoConstraints = false
        activityIndicator.color = .systemBlue
        activityIndicator.startAnimating()
        cell.contentView.addSubview(activityIndicator)
        
        NSLayoutConstraint.activate([
            activityIndicator.centerXAnchor.constraint(equalTo: cell.contentView.centerXAnchor),
            activityIndicator.centerYAnchor.constraint(equalTo: cell.contentView.centerYAnchor)
        ])
        
        // Remove indicator after loading (will be done in delegate)
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
            activityIndicator.stopAnimating()
            activityIndicator.removeFromSuperview()
        }
    }
    
    // MARK: - Reload Banners
    func reloadTopBanner() {
        topBannerView?.removeFromSuperview()
        topBannerView = nil
        
        // Clear container
        topBannerContainer.subviews.forEach { $0.removeFromSuperview() }
        
        setupTopBanner()
    }
    
    private func removeLoadingIndicator() {
        if let indicator = topBannerContainer.viewWithTag(1001) as? UIActivityIndicatorView {
            indicator.stopAnimating()
            indicator.removeFromSuperview()
        }
    }
}

// MARK: - UITableViewDataSource
extension ViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return sampleData.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let identifier = indexPath.row == sampleData.count - 2 || indexPath.row == sampleData.count - 3
            ? bannerCellIdentifier
            : cellIdentifier
        let cell = tableView.dequeueReusableCell(withIdentifier: identifier, for: indexPath)
        
        cell.contentView.subviews.forEach { $0.removeFromSuperview() }
        
        if indexPath.row == sampleData.count - 2 {
            // Use real banner instead of placeholder
            setupTableViewSimpleBanner(in: cell)
        } else if indexPath.row == sampleData.count - 3 {
            // Use real banner instead of placeholder
            setupTableViewRenderBanner(in: cell)
        } else {
            setupRegularCell(cell, at: indexPath)
        }
        
        return cell
    }
    
    private func setupRegularCell(_ cell: UITableViewCell, at indexPath: IndexPath) {
        let data = sampleData[indexPath.row]
        
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.backgroundColor = .systemGray6
        imageView.layer.cornerRadius = 8
        imageView.tintColor = .systemBlue
        
        let systemImages = [
            "photo", "mountain.2", "building.2", "leaf", "beach.umbrella",
            "building.columns", "pawprint", "fork.knife", "clock", "sparkles",
            "sportscourt", "paintpalette", "music.note", "laptopcomputer", "tshirt"
        ]
        let imageName = systemImages[indexPath.row % systemImages.count]
        imageView.image = UIImage(systemName: imageName)
        
        let titleLabel = UILabel()
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.text = data.title
        titleLabel.font = UIFont.boldSystemFont(ofSize: 18)
        titleLabel.textColor = .label
        titleLabel.numberOfLines = 1
        
        let descriptionLabel = UILabel()
        descriptionLabel.translatesAutoresizingMaskIntoConstraints = false
        descriptionLabel.text = data.description
        descriptionLabel.font = UIFont.systemFont(ofSize: 14)
        descriptionLabel.textColor = .secondaryLabel
        descriptionLabel.numberOfLines = 2
        
        cell.contentView.addSubview(imageView)
        cell.contentView.addSubview(titleLabel)
        cell.contentView.addSubview(descriptionLabel)
        
        NSLayoutConstraint.activate([
            imageView.leadingAnchor.constraint(equalTo: cell.contentView.leadingAnchor, constant: 16),
            imageView.centerYAnchor.constraint(equalTo: cell.contentView.centerYAnchor),
            imageView.widthAnchor.constraint(equalToConstant: 60),
            imageView.heightAnchor.constraint(equalToConstant: 60),
            
            titleLabel.leadingAnchor.constraint(equalTo: imageView.trailingAnchor, constant: 16),
            titleLabel.trailingAnchor.constraint(equalTo: cell.contentView.trailingAnchor, constant: -16),
            titleLabel.topAnchor.constraint(equalTo: cell.contentView.topAnchor, constant: 16),
            
            descriptionLabel.leadingAnchor.constraint(equalTo: imageView.trailingAnchor, constant: 16),
            descriptionLabel.trailingAnchor.constraint(equalTo: cell.contentView.trailingAnchor, constant: -16),
            descriptionLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 8),
            descriptionLabel.bottomAnchor.constraint(lessThanOrEqualTo: cell.contentView.bottomAnchor, constant: -16)
        ])
    }
}

// MARK: - UITableViewDelegate
extension ViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return indexPath.row == sampleData.count - 2 || indexPath.row == sampleData.count - 3
            ? 146 // Height for banner cell
            : 96
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        
        if indexPath.row == sampleData.count - 2 || indexPath.row == sampleData.count - 3 {
            print("Banner cell selected - reloading ad")
            // Reload banner cell
            tableView.reloadRows(at: [indexPath], with: .automatic)
        } else {
            let selectedItem = sampleData[indexPath.row]
            print("Selected: \(selectedItem.title)")
            
            let alert = UIAlertController(
                title: selectedItem.title,
                message: selectedItem.description,
                preferredStyle: .alert
            )
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            present(alert, animated: true)
        }
    }
}

// MARK: - BannerViewDelegate
extension ViewController: PrebidMobile.BannerViewDelegate {
    func bannerViewPresentationController() -> UIViewController? {
        return self
    }
    
    func bannerView(_ bannerView: PrebidMobile.BannerView, didFailToReceiveAdWith error: Error) {
        print("Banner view did fail to receive ad with error: \(error.localizedDescription)")
        
        // Remove loading indicator
        removeLoadingIndicator()
        
        if bannerView == tableViewSimpleBannerView || bannerView == tableViewRenderBannerView {
            print("Table view banner failed to load")
        } else if bannerView == topBannerView {
            print("Top banner failed to load")
            // Can hide or show placeholder
            DispatchQueue.main.async {
                // self.topBannerContainer.isHidden = true // Uncomment to hide on error
            }
        }
    }
    
    func bannerView(_ bannerView: PrebidMobile.BannerView, didReceiveAdWithAdSize adSize: CGSize) {
        print("✅ Banner view did receive ad with size: \(adSize)")
        
        // Remove loading indicator
        removeLoadingIndicator()
        
        if bannerView == tableViewSimpleBannerView || bannerView == tableViewRenderBannerView{
            tableView.beginUpdates()
            tableView.endUpdates()
        } else if bannerView == topBannerView {
            print("Top banner loaded successfully")
        }
    }
    
    func bannerViewWillPresentModal(_ bannerView: PrebidMobile.BannerView) {
        print("Banner will present modal view")
    }
    
    func bannerViewDidDismissModal(_ bannerView: PrebidMobile.BannerView) {
        print("Banner did dismiss modal view")
    }
}
