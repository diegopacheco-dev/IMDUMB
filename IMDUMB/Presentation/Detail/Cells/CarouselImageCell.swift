//
//  CarouselImageCell.swift
//  IMDUMB
//
//  Created by Diego Pacheco on 19/05/26.
//

import UIKit
import SDWebImage

class CarouselImageCell: UICollectionViewCell {

    @IBOutlet weak var imageView: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setupViews()
    }
    
    private func setupViews() {
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.backgroundColor = .lightGray
    }
    
    func configure(imageURL: URL?) {
        imageView.sd_setImage(
            with: imageURL,
            placeholderImage: nil,
            options: [.retryFailed]
        ) { [weak self] image, error, _, _ in
            if error != nil {
                self?.showErrorState()
            }
            
        }
    }
    
    private func showErrorState() {
        imageView.image = UIImage(systemName: "photo.fill")
        imageView.tintColor = .systemGray3
        imageView.contentMode = .center
        imageView.backgroundColor = .darkGray
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        imageView.sd_cancelCurrentImageLoad()
        imageView.image = nil
        imageView.contentMode = .scaleAspectFill
        imageView.backgroundColor = .lightGray
    }

}
