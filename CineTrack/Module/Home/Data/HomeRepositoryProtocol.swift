//
//  HomeRepositoryProtocol.swift
//  CineTrack
//
//  Created by Sai Balaji on 01/01/27.
//

import Foundation

protocol HomeRepositoryProtocol{
    func getTrendingMovies()async throws  -> [MovieEntity]
    func getTrendingTVShows()async throws  -> [MovieEntity]
}



