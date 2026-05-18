//
//  GenreCollectionViewCell.swift
//  IMDUMB
//
//  Created by Diego Pacheco on 17/05/26.
//

import UIKit

protocol GenreCollectionViewCellDelegate: AnyObject {

    func openMovie(_ movie: Movie)
    
}

class GenreCollectionViewCell: UICollectionViewCell {

    @IBOutlet weak var genreTitleLabel: UILabel!
    @IBOutlet weak var tableView: UITableView!
    
    weak var delegate: GenreCollectionViewCellDelegate?
    
    private var movies: [Movie] = []
    private var shouldShowMovieRatings: Bool = true
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setupViews()
    }
    
    func setupViews() {
        tableView.register(UINib(nibName: "MovieTableViewCell", bundle: nil), forCellReuseIdentifier: "MovieTableViewCell")
        tableView.dataSource = self
        tableView.delegate = self
        tableView.separatorColor = .separatorDarkMode
        contentView.layer.cornerRadius = 16
        contentView.layer.masksToBounds = true
        contentView.backgroundColor = .backgroundDarkMode
    }
    
    func configure(
        genre: Genre,
        state: GenreLoadingState?,
        movies: [Movie],
        shouldShowMovieRatings: Bool
    ) {
        genreTitleLabel.text = genre.name
        self.shouldShowMovieRatings = shouldShowMovieRatings
        self.movies = movies
        switch state {
        case .none, .loading:
            tableView.isHidden = true
        case .loaded:
            tableView.isHidden = false
            tableView.reloadData()
        case .error:
            tableView.isHidden = true
        }
    }

}

extension GenreCollectionViewCell: UITableViewDataSource, UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return movies.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard indexPath.row < movies.count else { return UITableViewCell() }
        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: "MovieTableViewCell",
            for: indexPath
        ) as? MovieTableViewCell else {
            return UITableViewCell()
        }
        cell.configure(movie: movies[indexPath.row], shouldShowMovieRatings: shouldShowMovieRatings)
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        guard indexPath.row < movies.count else { return }
        let movie = movies[indexPath.row]
        delegate?.openMovie(movie)
    }
    
}
