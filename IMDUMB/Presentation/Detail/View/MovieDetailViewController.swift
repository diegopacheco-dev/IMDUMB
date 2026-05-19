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
    var actors: [MovieActor] { get }
    func viewDidLoad()
    
}

class MovieDetailViewController: UIViewController {
    
    @IBOutlet weak var imagesCollectionView: UICollectionView!
    @IBOutlet weak var pageControlView: UIPageControl!
    @IBOutlet weak var descriptionLabelView: UILabel!
    @IBOutlet weak var ratingLabelView: UILabel!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var voteCountLabel: UILabel!
    @IBOutlet weak var ratingContainerView: UIView!
    @IBOutlet weak var actorsCollectionView: UICollectionView!
    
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
        setupActorsCollection()
    }
    
    private func setupCarousel() {
        let nib = UINib(nibName: String(describing: CarouselImageCell.self), bundle: nil)
        imagesCollectionView.register(nib, forCellWithReuseIdentifier: String(describing: CarouselImageCell.self))
        imagesCollectionView.dataSource = self
        imagesCollectionView.delegate = self
        imagesCollectionView.showsHorizontalScrollIndicator = false
        imagesCollectionView.isPagingEnabled = true
        imagesCollectionView.backgroundColor = UIColor(named: "Surface")
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 0
        imagesCollectionView.collectionViewLayout = layout
    }
    
    private func setupActorsCollection() {
        let nib = UINib(nibName: String(describing: CarouselActorCell.self), bundle: nil)
        actorsCollectionView.register(nib, forCellWithReuseIdentifier: String(describing: CarouselActorCell.self))
        actorsCollectionView.dataSource = self
        actorsCollectionView.delegate = self
        actorsCollectionView.showsHorizontalScrollIndicator = false
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 12
        layout.sectionInset = UIEdgeInsets(top: 0, left: 16, bottom: 0, right: 16)
        actorsCollectionView.collectionViewLayout = layout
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
    
    func reloadImages() {
        pageControlView.numberOfPages = presenter.images.count
        imagesCollectionView.reloadData()
    }
    
    func reloadActors() {
        actorsCollectionView.reloadData()
    }
    
}


extension MovieDetailViewController: UICollectionViewDataSource {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        collectionView == imagesCollectionView ?  presenter.images.count : presenter.actors.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if collectionView == self.imagesCollectionView {
            guard indexPath.row < presenter.images.count,
                  let cell = collectionView.dequeueReusableCell(
                    withReuseIdentifier: String(describing: CarouselImageCell.self),
                    for: indexPath
                  ) as? CarouselImageCell else {
                return UICollectionViewCell()
            }
            cell.configure(imageURL: presenter.images[indexPath.item].url)
            return cell
        }
        
        guard indexPath.row < presenter.actors.count,
              let cell = collectionView.dequeueReusableCell(
                withReuseIdentifier: String(describing: CarouselActorCell.self),
                for: indexPath
              ) as? CarouselActorCell else {
            return UICollectionViewCell()
        }
        cell.configure(actor: presenter.actors[indexPath.item])
        return cell
    }
    
}


extension MovieDetailViewController: UICollectionViewDelegateFlowLayout {
    
    func collectionView(
        _ collectionView: UICollectionView,
        layout collectionViewLayout: UICollectionViewLayout,
        sizeForItemAt indexPath: IndexPath
    ) -> CGSize {
        if collectionView == self.imagesCollectionView {
            return collectionView.frame.size
        }
        return CGSize(width: 64, height: actorsCollectionView.frame.height
        )
    }
    
    func collectionView(
        _ collectionView: UICollectionView,
        layout collectionViewLayout: UICollectionViewLayout,
        minimumLineSpacingForSectionAt section: Int
    ) -> CGFloat {
        collectionView == self.imagesCollectionView ? 0 : 12
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        guard scrollView == imagesCollectionView,
              scrollView.frame.width > 0 else { return }
        let pageIndex = Int(scrollView.contentOffset.x / scrollView.frame.width)
        pageControlView.currentPage = pageIndex
    }
    
}
