//
//  ViewController.swift
//  MovieDB
//
//  Created by Maneesh Busi on 12/9/26.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var movieTableView: UITableView!
    
    let movies: [Movie] = [
        Movie(
            name: "Star Wars episode 1",
            tagline: "The Phantom Menace",
            posterImage: "episode1"
        ),
        Movie(
            name: "Star Wars episode 2",
            tagline: "Attack of the Clones",
            posterImage: "episode2"
        ),
        Movie(
            name: "Star Wars episode 3",
            tagline: "Revenge of the Sith",
            posterImage: "episode3"
        ),
        Movie(
            name: "Star Wars episode 4",
            tagline: "A New Hope",
            posterImage: "episode4"
        ),
        Movie(
            name: "Star Wars episode 5",
            tagline: "The Empire Strikes Back",
            posterImage: "episode5"
        ),
        Movie(
            name: "Star Wars episode 6",
            tagline: "Return of the Jedi",
            posterImage: "episode6"
        ),
        Movie(
            name: "Star Wars episode 7",
            tagline: "The Force Awakens",
            posterImage: "episode7"
        ),
        Movie(
            name: "Star Wars episode 8",
            tagline: "The Last Jedi",
            posterImage: "episode8"
        ),
        Movie(
            name: "Star Wars episode 9",
            tagline: "The Rise of Skywalker",
            posterImage: "episode9"
        )
    ]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        movieTableView.dataSource = self
        movieTableView.rowHeight = 90
    }
    
    
}

extension ViewController: UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        movies.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = movieTableView.dequeueReusableCell(
            withIdentifier: "MovieCell",
            for: indexPath
        ) as! MovieCell
        
        cell.configure(with: movies[indexPath.row])
        
        return cell
    }
    
    
}
