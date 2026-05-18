//
//  MovieDetailViewController.swift
//  IMDUMB
//
//  Created by Diego Pacheco on 18/05/26.
//

import UIKit
import SDWebImage

protocol MovieDetailPresenterProtocol {
    
    func viewDidLoad()
    
}

class MovieDetailViewController: UIViewController {

    @IBOutlet weak var descriptionLabelView: UILabel!
    @IBOutlet weak var ratingLabelView: UILabel!
    @IBOutlet weak var posterImageView: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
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
        posterImageView.tintColor = .lightGray
        posterImageView.contentMode = .scaleAspectFit
        posterImageView.clipsToBounds = true
        titleLabel.numberOfLines = 0
        descriptionLabelView.numberOfLines = 0
        ratingContainerView.layer.cornerRadius = 16
    }

}

extension MovieDetailViewController: MovieDetailViewProtocol {
    
    func displayMovie(_ movie: Movie, shouldShowRatings: Bool) {
        titleLabel.text = movie.title
        descriptionLabelView.text = movie.description
        ratingLabelView.text = String(format: "%.1f", movie.voteAverage)
        ratingContainerView.isHidden = !shouldShowRatings
        posterImageView.sd_setImage(
            with: URL(string: Environment.imageBaseURL + movie.posterPath),
            placeholderImage: UIImage(systemName: "film")?.withRenderingMode(.alwaysTemplate),
            options: [.progressiveLoad]
        ) { [weak self] _, _, _, _ in
            self?.posterImageView.contentMode =
                .scaleAspectFill
        }
    }
    
}
