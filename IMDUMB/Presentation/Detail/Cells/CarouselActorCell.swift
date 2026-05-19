//
//  CarouselActorCell.swift
//  IMDUMB
//
//  Created by Diego Pacheco on 19/05/26.
//

import UIKit
import SDWebImage

class CarouselActorCell: UICollectionViewCell {
    
    @IBOutlet weak var photoImageView: UIImageView!
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var characterLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setupViews()
    }
    
    private func setupViews() {
        photoImageView.layer.cornerRadius = photoImageView.frame.width / 2
        photoImageView.clipsToBounds = true
        photoImageView.contentMode = .scaleAspectFill
        photoImageView.backgroundColor = .lightGray
        photoImageView.tintColor = .lightGray
    }
    
    func configure(actor: MovieActor) {
        nameLabel.text = actor.name
        characterLabel.text = actor.character
        photoImageView.sd_setImage(
            with: actor.profileURL,
            placeholderImage: UIImage(systemName: "person.fill")?.withRenderingMode(.alwaysTemplate)
        )
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        photoImageView.sd_cancelCurrentImageLoad()
        photoImageView.image = nil
        nameLabel.text = nil
        characterLabel.text = nil
    }

}
