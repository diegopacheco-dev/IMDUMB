//
//  MovieTableViewCell.swift
//  IMDUMB
//
//  Created by Diego Pacheco on 18/05/26.
//

import UIKit
import SDWebImage

class MovieTableViewCell: UITableViewCell {
    
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var posterImageView: UIImageView!
    @IBOutlet weak var releaseDateLabelView: UILabel!
    @IBOutlet weak var ratedLabelView: UILabel!
    @IBOutlet weak var ratedImageView: UIImageView!
    
    private var shouldShowMovieRatings: Bool = true
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setupViews()
        
    }
    
    private func setupViews() {
        posterImageView.tintColor = .lightGray
        posterImageView.contentMode = .scaleAspectFit
        posterImageView.layer.cornerRadius = 5
        posterImageView.clipsToBounds = true
        selectionStyle = .none
        ratedImageView.image = UIImage(systemName: "star.fill")
        ratedImageView.tintColor = .systemOrange
        contentView.backgroundColor = .backgroundDarkMode
    }
    
    func configure(movie: Movie, shouldShowMovieRatings: Bool) {
        titleLabel.text = movie.title
        releaseDateLabelView.text = movie.releaseDate
        posterImageView.sd_setImage(
            with: URL(string: Environment.imageBaseURL + movie.posterPath),
            placeholderImage: UIImage(systemName: "film")?.withRenderingMode(.alwaysTemplate),
            options: [.progressiveLoad]
        ) { [weak self] _, _, _, _ in
            self?.posterImageView.contentMode =
                .scaleAspectFill
        }
        ratedLabelView.text = String(format: "%.1f", movie.voteAverage)
        ratedImageView.isHidden = !shouldShowMovieRatings
        ratedLabelView.isHidden = !shouldShowMovieRatings
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        posterImageView.sd_cancelCurrentImageLoad()
        posterImageView.image = nil
        titleLabel.text = nil
        releaseDateLabelView.text = nil
    }
    
}
