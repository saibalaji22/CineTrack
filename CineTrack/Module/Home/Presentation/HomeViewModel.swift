//
//  HomeViewModel.swift
//  CineTrack
//
//  Created by Sai Balaji on 01/01/27.
//

import Foundation
import SwiftUI
import Combine

class HomeViewModel: ObservableObject{
    @Published var movies = [MovieEntity]()
   
    @Published var errorMessage: String = ""
    @Published var showMessage: Bool = false
    @Published var isLoading: Bool = false
    private let movieInteractor: TrendingMovieInteractorProtocol
    private let tvInteractor: TrendingTVInteractorProtocol
    init(movieInteractor: TrendingMovieInteractorProtocol, tvInteractor: TrendingTVInteractorProtocol) {
        self.movieInteractor = movieInteractor
        self.tvInteractor = tvInteractor
    }
    func getTrendingMovies()async {
        defer{
            self.isLoading = false
        }
        do{
            let result = try await movieInteractor.execute()
            self.movies = result
        }
        catch{
            print(error)
            errorMessage = error.localizedDescription
            self.showMessage = true
        }
    }
    func getTrendingTVShows()async {
        defer{
            self.isLoading = false
        }
        do{
            let result = try await tvInteractor.execute()
            self.movies = result
        }
        catch{
            print(error)
            errorMessage = error.localizedDescription
            self.showMessage = true
        }
    }
}
