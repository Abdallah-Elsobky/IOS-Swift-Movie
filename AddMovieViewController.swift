//
//  AddMovieViewController.swift
//  lab-2
//
//  Created by Elsobky on 18/04/2026.
//

import UIKit

class AddMovieViewController: UIViewController {
    
    @IBOutlet weak var titleText: UITextField!
    
    @IBOutlet weak var generText: UITextField!
    @IBOutlet weak var yearText: UITextField!
    @IBOutlet weak var imageText: UITextField!
    @IBOutlet weak var ratingText: UITextField!
    var delegate: AddMovieDelegate?
    
    @IBAction func addBtn(_ sender: Any) {
        let newMovie = Movie(
            title: titleText.text ?? "Unknown",
            image: imageText.text ?? "",
            rating: Float(ratingText.text ?? "0") ?? 0.0,
            releaseYear: Int(yearText.text ?? "1") ?? 2022,
                    genre: ["Action"]
                )

        delegate?.didAddMovie(movie: newMovie)
        navigationController?.popViewController(animated: true)
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Do any additional setup after loading the view.
    }
}


protocol AddMovieDelegate: AnyObject {
    func didAddMovie(movie: Movie)
}
