//
//  MovieCell.swift
//  MovieDB
//
//  Created by Maneesh Busi on 12/9/26.
//

import UIKit

class MovieCell: UITableViewCell {

    @IBOutlet weak var posterImageView: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var tagLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        posterImageView.layer.cornerRadius = 40
        selectionStyle = .none
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func configure(with movie: Movie){
        posterImageView.image = UIImage(named: movie.posterImage)
//        posterImageView.image = UIImage(systemName: "circle")
        titleLabel.text = movie.name
        tagLabel.text = movie.tagline
    }

}
