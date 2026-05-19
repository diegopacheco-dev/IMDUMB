//
//  MovieDetailViewController.swift
//  IMDUMB
//
//  Created by Diego Pacheco on 18/05/26.
//

import UIKit
import SDWebImage

protocol MovieDetailPresenterProtocol {
    
    var images: [MovieImage] { get }
    func viewDidLoad()
    
}

class MovieDetailViewController: UIViewController {
    
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var pageControlView: UIPageControl!
    @IBOutlet weak var descriptionLabelView: UILabel!
    @IBOutlet weak var ratingLabelView: UILabel!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var voteCountLabel: UILabel!
    @IBOutlet weak var ratingContainerView: UIView!
    
    private let presenter: MovieDetailPresenterProtocol
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupViews()
        presenter.viewDidLoad()
    }
    
    init(presenter: MovieDetailPresenterProtocol) {
        self.presenter = presenter
        
        super.init(nibName: String(describing: MovieDetailViewController.self), bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        return nil
    }
    
    func setupViews() {
        titleLabel.numberOfLines = 0
        descriptionLabelView.numberOfLines = 0
        ratingContainerView.layer.cornerRadius = 10
        setupCarousel()
    }
    
    private func setupCarousel() {
        let nib = UINib(nibName: String(describing: CarouselImageCell.self), bundle: nil)
        collectionView.register(nib, forCellWithReuseIdentifier: String(describing: CarouselImageCell.self))
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.isPagingEnabled = true
        collectionView.backgroundColor = UIColor(named: "Surface")
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 0
        collectionView.collectionViewLayout = layout
    }
    
}

extension MovieDetailViewController: MovieDetailViewProtocol {
    
    func displayMovie(_ movie: Movie, shouldShowRatings: Bool) {
        titleLabel.text = movie.title
        voteCountLabel.text = "\(movie.voteCount.description) votos"
        descriptionLabelView.text = movie.description
        ratingLabelView.text = String(format: "%.1f", movie.voteAverage)
        ratingContainerView.isHidden = !shouldShowRatings
    }
    
    func reloadData() {
        pageControlView.numberOfPages = presenter.images.count
        collectionView.reloadData()
    }
    
}


extension MovieDetailViewController: UICollectionViewDataSource {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        presenter.images.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard indexPath.row < presenter.images.count else {
            return UICollectionViewCell()
        }
        guard let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: String(describing: CarouselImageCell.self),
            for: indexPath) as? CarouselImageCell else {
            return UICollectionViewCell()
        }
        cell.configure(imageURL: presenter.images[indexPath.item].url)
        return cell
    }
    
}


extension MovieDetailViewController: UICollectionViewDelegateFlowLayout {
    
    func collectionView(
        _ collectionView: UICollectionView,
        layout collectionViewLayout: UICollectionViewLayout,
        sizeForItemAt indexPath: IndexPath
    ) -> CGSize {
        collectionView.frame.size
    }
    
    func collectionView(
        _ collectionView: UICollectionView,
        layout collectionViewLayout: UICollectionViewLayout,
        minimumLineSpacingForSectionAt section: Int
    ) -> CGFloat { 0 }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        guard scrollView.frame.width > 0 else { return }
        let pageIndex = Int(scrollView.contentOffset.x / scrollView.frame.width)
        pageControlView.currentPage = pageIndex
    }
    
}
