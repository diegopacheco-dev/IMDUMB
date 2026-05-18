//
//  HomeViewController.swift
//  IMDUMB
//
//  Created by Diego Pacheco on 17/05/26.
//

import UIKit

class HomeViewController: UIViewController {
    
    private var layoutConfigured = false
    
    var presenter: HomePresenterProtocol!
    
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var collectionView: UICollectionView!
    
    init() {
        super.init(nibName: String(describing: HomeViewController.self), bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        return nil
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        presenter.view = self
        presenter.viewDidLoad()
        setupViews()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        guard !layoutConfigured else { return }
        layoutConfigured = true
        setupCollectionViewLayout()
    }
    
    private func setupViews() {
        collectionView.register(
            UINib(nibName: "GenreCollectionViewCell", bundle: nil),
            forCellWithReuseIdentifier: "GenreCollectionViewCell"
        )
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.backgroundColor = .systemGroupedBackground
        titleLabel.text = "Peliculas"
    }
    
    private func setupCollectionViewLayout() {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 12
        layout.sectionInset = UIEdgeInsets(top: 12, left: 16, bottom: 42, right: 16)
        collectionView.collectionViewLayout = layout
    }
    
}

extension HomeViewController: UICollectionViewDataSource {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return presenter.numberOfGenres
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: "GenreCollectionViewCell",
            for: indexPath
        ) as? GenreCollectionViewCell else {
            return UICollectionViewCell()
        }
        let genre = presenter.genre(at: indexPath.row)
        cell.delegate = self
        cell.configure(
            genre: genre,
            state: presenter.loadingState(for: genre.id),
            movies: presenter.movies(for: genre.id),
            shouldShowMovieRatings: presenter.shouldShowMovieRatings
        )
        return cell
    }
    
}

extension HomeViewController: UICollectionViewDelegate {
    
    func collectionView(
        _ collectionView: UICollectionView,
        willDisplay cell: UICollectionViewCell,
        forItemAt indexPath: IndexPath
    ) {
        let genre = presenter.genre(at: indexPath.item)
        Task {
            await presenter.fetchMovies(
                at: indexPath.item,
                genre: genre
            )
        }
    }
    
}

extension HomeViewController: UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        CGSize(
            width: 220,
            height: collectionView.frame.height - 60
        )
    }
    
}

extension HomeViewController: HomeViewProtocol {
    
    func reloadGenres() {
        DispatchQueue.main.async {
            self.collectionView.reloadData()
        }
    }
    
    func reloadGenre(at index: Int) {
        DispatchQueue.main.async {
            self.collectionView.reloadItems(at: [IndexPath(item: index, section: 0)])
        }
    }
    
    func showError(message: String) {
        DispatchQueue.main.async {
            let alert = UIAlertController(
                title: "Error",
                message: message,
                preferredStyle: .alert
            )
            alert.addAction(
                UIAlertAction(
                    title: "OK",
                    style: .default
                )
            )
            self.present(alert, animated: true)
        }
    }
    
    func reloadHomeState() {
        DispatchQueue.main.async {
            self.collectionView.reloadData()
        }
    }
    
}

extension HomeViewController: GenreCollectionViewCellDelegate {
    
    func openMovie(_ movie: Movie) {
        presenter.goToMovie(movie)
    }
    
}
