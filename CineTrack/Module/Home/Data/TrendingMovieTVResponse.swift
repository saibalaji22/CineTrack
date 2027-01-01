//
//  TrendingMovieTVResponse.swift
//  CineTrack
//
//  Created by Sai Balaji on 01/01/27.
//

import Foundation

struct TrendingMoviesResponse: Decodable {
    let page: Int?
    let results: [MovieDTO]?
    let totalPages: Int?
    let totalResults: Int?

    enum CodingKeys: String, CodingKey {
        case page
        case results
        case totalPages = "total_pages"
        case totalResults = "total_results"
    }
}

struct MovieDTO: Decodable {
    let id: Int?
    // Movie fields
    let title: String?
    let originalTitle: String?
    let releaseDate: String?
    let video: Bool?
    // TV fields
    let name: String?
    let originalName: String?
    let firstAirDate: String?
    let originCountry: [String]?
    // Shared fields
    let overview: String?
    let posterPath: String?
    let backdropPath: String?
    let genreIds: [Int]?
    let popularity: Double?
    let voteAverage: Double?
    let voteCount: Int?
    let adult: Bool?
    let originalLanguage: String?
    let mediaType: String?

    enum CodingKeys: String, CodingKey {
        case id
        case title
        case originalTitle = "original_title"
        case releaseDate = "release_date"
        case video
        case name
        case originalName = "original_name"
        case firstAirDate = "first_air_date"
        case originCountry = "origin_country"
        case overview
        case posterPath = "poster_path"
        case backdropPath = "backdrop_path"
        case genreIds = "genre_ids"
        case popularity
        case voteAverage = "vote_average"
        case voteCount = "vote_count"
        case adult
        case originalLanguage = "original_language"
        case mediaType = "media_type"
    }

    // Unified accessors — UI uses these, never title/name directly
    var displayTitle: String { title ?? name ?? "Unknown" }
    var displayDate: String { releaseDate ?? firstAirDate ?? "" }
    var displayYear: String { String(displayDate.prefix(4)) }
}
