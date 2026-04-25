//
//  MovieTableViewController.swift
//  lab-2
//
//  Created by Elsobky on 15/04/2026.
//

import UIKit
class MovieTableViewController: UITableViewController, AddMovieDelegate {

    var movies: [Movie] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        loadMovies()
    }
    
    func loadMovies() {
        movies = [
            Movie(title: "Inception", image: "https://images.pexels.com/photos/11783034/pexels-photo-11783034.jpeg", rating: 8.8, releaseYear: 2010, genre: ["Sci-Fi", "Action"]),
            Movie(title: "Interstellar", image: "https://images.pexels.com/photos/23793/rocket-launch-space-discovery.jpg", rating: 8.6, releaseYear: 2014, genre: ["Sci-Fi", "Drama"]),
            Movie(title: "Titanic", image: "https://images.pexels.com/photos/32609063/pexels-photo-32609063.jpeg", rating: 7.8, releaseYear: 1997, genre: ["Romance", "Drama"]),
            Movie(title: "Joker", image: "https://images.pexels.com/photos/29082396/pexels-photo-29082396.jpeg", rating: 8.4, releaseYear: 2019, genre: ["Crime", "Drama"]),
            Movie(title: "Avengers", image: "https://images.pexels.com/photos/13019931/pexels-photo-13019931.jpeg", rating: 8.0, releaseYear: 2012, genre: ["Action", "Adventure"])
        ]
    }
    
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return movies.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        
        let movie = movies[indexPath.row]
        cell.textLabel?.text = movie.title
        cell.detailTextLabel?.text = movie.genre.joined(separator: ", ")
        cell.detailTextLabel?.textColor = UIColor.lightGray
        cell.detailTextLabel?.font = UIFont.systemFont(ofSize: 11, weight: .regular)
        return cell
    }
    
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        performSegue(withIdentifier: "showDetails", sender: movies[indexPath.row])
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "showDetails" {
            let destination = segue.destination as! MovieDetailsViewController
            destination.movie = sender as? Movie
        }
        
        if segue.identifier == "addNewMovie" {
            let destination = segue.destination as! AddMovieViewController
            destination.delegate = self
        }
    }
    
    func didAddMovie(movie: Movie) {
        movies.append(movie)
        tableView.reloadData()
    }
}
