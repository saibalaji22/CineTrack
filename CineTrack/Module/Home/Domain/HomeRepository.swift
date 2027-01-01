//
//  HomeRepository.swift
//  CineTrack
//
//  Created by Sai Balaji on 01/01/27.
//

import Foundation

class HomeRepository: HomeRepositoryProtocol{
    private let service: NetworkServiceProtocol
    init(service: NetworkServiceProtocol) {
        self.service = service
    }
    func getTrendingMovies() async throws -> [MovieEntity] {
        let trendingMovies: TrendingMoviesResponse = try await service.performRequest(endPoint: Endpoint.TrendingMovies, body: nil as String?)
        if let result = trendingMovies.results{
            return result.map { movieDTO in
                return MovieEntity(title: movieDTO.title ?? "\(movieDTO.originalTitle ?? "N/A")", originalTitle: movieDTO.originalTitle ?? "", releaseYear: movieDTO.releaseDate ?? "", rating: movieDTO.voteAverage ?? 0.0, movieDescription: movieDTO.overview ?? "",posterImagePath: "https://image.tmdb.org/t/p/w500/\(movieDTO.posterPath ?? "")")
            }
        }
        return []
    }
    func getTrendingTVShows() async throws -> [MovieEntity] {
        let trendingTVShows: TrendingMoviesResponse = try await service.performRequest(endPoint: Endpoint.TrendingTVShows, body: nil as String?)
        if let result = trendingTVShows.results{
            return result.map { movieDTO in
                return MovieEntity(title: movieDTO.name ?? "\(movieDTO.originalName ?? "N/A")", originalTitle: movieDTO.originalTitle ?? "N/A", releaseYear: movieDTO.firstAirDate ?? "", rating: movieDTO.voteAverage ?? 0.0, movieDescription: movieDTO.overview ?? "",posterImagePath: "https://image.tmdb.org/t/p/w500/\(movieDTO.posterPath ?? "")")
            }
        }
        return []
    }
}
