//
//  Constants.swift
//  DSMovie
//
//  Created by Dilshod Sobirov on 27/12/2025.
//

import Foundation

struct Constants {
    static let homeString = "Home"
    static let upcomingString = "Upcoming"
    static let searchString = "Search"
    static let downloadString = "Download"
    static let playString = "Play"
    static let trendingMovieString = "Trending Movies"
    static let trendingTVString = "Trending TV"
    static let topRatedMovieString = "Top Rated Movie"
    static let topRatedTVString = "Top Rated TV"
    static let movieSearchString = "Movie Search"
    static let tvSearchString = "TV Search"
    static let moviePlaceHolderString = "Search for a Movie"
    static let tvPlaceHolderString = "Search for a TV Show"

    
    static let homeIconString = "house"
    static let upcomingIconString = "play.circle"
    static let searchIconString = "magnifyingglass"
    static let downloadIconString = "arrow.down.circle"
    static let tvIconString = "tv"
    static let movieIconString = "movieclapper"
    
    
    static let testTitleURL  = "https://www.themoviedb.org/t/p/w1280/e5YaWNyarsrL3uAms3dLEt8zTWv.jpg"
    static let testTitleURL2  = "https://www.themoviedb.org/t/p/w1280/9egFcRMV4Z3ZdcaJAYoxmnbqZE7.jpg"
    static let testTitleURL3  = "https://www.themoviedb.org/t/p/w1280/18VqvEIxSjZLb8HvkmySVNbLa19.jpg"
    
    
    static let posterURLStart = "https://www.themoviedb.org/t/p/w1280/"
    
    static func addPosterPath(to titles: inout[Title]){
        for index in titles.indices{
            if let path = titles[index].posterPath{
                titles[index].posterPath = Constants.posterURLStart + path
            }
        }
    }
    
}

enum YoutubeURLStrings: String {
    case trailer = "trailer"
    case queryShorten = "q"
    case space = " "
    case key = "key"
}

