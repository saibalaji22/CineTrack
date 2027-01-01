//
//  NetworkService.swift
//  CineTrack
//
//  Created by Sai Balaji on 01/01/27.
//

import Foundation

struct Constant{
    static let BASE_URL = "https://api.themoviedb.org/3"
    static let BEARER_TOKEN = "eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiIxOTE3ZmZkZTIwZjUyYjZlM2EwOTljOTBkYTAwMjA5YyIsIm5iZiI6MTY4NTQxNjkxMC4zOTYsInN1YiI6IjY0NzU2YmNlOTI0Y2U2MDEzM2IwMzY1OCIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.DjzVXegoVAG_Awb2dnT6CosZHhr74IiBV2Rjpd-U3UU"
}
protocol EndPointProtocol{
    var baseUrl: URL {get }
    var endPoint: String{get }
    var queryItems: [URLQueryItem]{get }
    var headers: [String:String]{get }
    var httpMethod: String{get }
}
enum NetworkServiceError: LocalizedError{
    case invalidUrl(url: String)
    case invalidServerResponse
    case invalidStatusCode(code: Int)
    case decodingError(message: String)
    
    var errorDescription: String?{
        switch self {
        case .invalidUrl(let url):
            return "Invalid Url \(url)"
        case .invalidServerResponse:
            return "Invalid server response"
        case .invalidStatusCode(let code):
            return "Invalid status code \(code)"
        case .decodingError(let message):
            return "Decoding error \(message)"
        }
    }
    
}
extension EndPointProtocol{
    func makeRequest()throws -> URLRequest {
        var mergedUrl = baseUrl.appendingPathComponent(endPoint)
        var urlComponents = URLComponents(url: mergedUrl, resolvingAgainstBaseURL: true)
        urlComponents?.queryItems = queryItems
        guard let finalUrl = urlComponents?.url else{throw NetworkServiceError.invalidUrl(url: mergedUrl.absoluteString)}
        var request = URLRequest(url: finalUrl)
        request.httpMethod = httpMethod
        headers.forEach { (key,value) in
            request.setValue(value, forHTTPHeaderField: key)
        }
        return request
        
    }
}

protocol NetworkServiceProtocol{
    func performRequest<U:Encodable,T:Decodable>(endPoint: EndPointProtocol,body: U?)async throws -> T
}

enum Endpoint: EndPointProtocol{
    case TrendingMovies
    case TrendingTVShows
    
    var baseUrl: URL{
        switch self {
        case .TrendingMovies:
            return URL(string: Constant.BASE_URL)!
        case .TrendingTVShows:
            return URL(string: Constant.BASE_URL)!
        }
    }
    var endPoint: String{
        switch self {
        case .TrendingMovies:
            return "trending/movie/week"
        case .TrendingTVShows:
            return "trending/tv/week"
        }
    }
    var queryItems: [URLQueryItem]{
        switch self {
        case .TrendingMovies:
            return []
        case .TrendingTVShows:
            return []
        }
    }
    var headers: [String : String]{
        switch self {
        case .TrendingMovies:
            return [
                "Authorization": "Bearer \(Constant.BEARER_TOKEN)"
            ]
        case .TrendingTVShows:
            return [
                "Authorization": "Bearer \(Constant.BEARER_TOKEN)"
            ]
        }
    }
    var httpMethod: String{
        switch self {
        case .TrendingMovies:
            return "GET"
        case .TrendingTVShows:
            return "GET"
        }
    }
}


class NetworkService: NetworkServiceProtocol{
    func performRequest<U:Encodable,T:Decodable>(endPoint: EndPointProtocol,body: U?)async throws -> T{
        var request = try endPoint.makeRequest()
        var session = URLSession(configuration: .default)
        if let body{
            let encodedBody = try JSONEncoder().encode(body)
            request.httpBody = encodedBody
        }
        let (data, response) = try await session.data(for: request)
        guard let httpResponse = response as? HTTPURLResponse else{throw NetworkServiceError.invalidServerResponse}
        guard (200...299).contains(httpResponse.statusCode) else{throw NetworkServiceError.invalidStatusCode(code: httpResponse.statusCode)}
        let decodedData = try JSONDecoder().decode(T.self, from: data)
        return decodedData
    }
}
