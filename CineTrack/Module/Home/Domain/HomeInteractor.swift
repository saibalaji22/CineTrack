//
//  HomeInteractor.swift
//  CineTrack
//
//  Created by Sai Balaji on 01/01/27.
//

import Foundation

protocol TrendingMovieInteractorProtocol{
    func execute()async throws -> [MovieEntity]
}
protocol TrendingTVInteractorProtocol{
    func execute()async throws -> [MovieEntity]
}


class TrendingMovieInteractor: TrendingMovieInteractorProtocol{
    private let repo: HomeRepositoryProtocol
    init(repo: HomeRepositoryProtocol) {
        self.repo = repo
    }
    func execute() async throws -> [MovieEntity] {
        let result = try await repo.getTrendingMovies()
        return result
    }
}
class TredningTVInteractor: TrendingTVInteractorProtocol{
    private let reop: HomeRepositoryProtocol
    init(reop: HomeRepositoryProtocol) {
        self.reop = reop
    }
    func execute() async throws -> [MovieEntity] {
        let result = try await reop.getTrendingTVShows()
        return result
    }
}
