//
//  MovieDetailsViewController.swift
//  lab-2
//
//  Created by Elsobky on 15/04/2026.
//

import UIKit

import SDWebImage

class MovieDetailsViewController: UIViewController {

    @IBOutlet weak var imageView: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var ratingLabel: UILabel!
    @IBOutlet weak var yearLabel: UILabel!
    @IBOutlet weak var genreLabel: UILabel!

    var movie: Movie?

    override func viewDidLoad() {
        super.viewDidLoad()
        
        if let movie = movie {
            titleLabel.text = movie.title
            ratingLabel.text = "Rating: \(movie.rating)"
            yearLabel.text = "Year: \(movie.releaseYear)"
            genreLabel.text = "Genre: \(movie.genre.joined(separator: ", "))"
            if let url = URL(string: movie.image) {
                imageView.sd_setImage(with: url, placeholderImage: UIImage(named: "placeholder"))
            }
        }
    }
}
