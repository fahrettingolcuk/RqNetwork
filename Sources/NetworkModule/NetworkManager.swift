//
//  NetworkManager.swift
//  NetworkModule
//
//  Created by Fahrettin Gölcük on 29.07.2025.
//

import Foundation

public struct NetworkManager {
  private let session: URLSession
  
  public init(session: URLSession = .shared) {
    self.session = session
  }
  
  public func request<T: Decodable>(
    _ endPoint: APIEndpoint,
    decoder: JSONDecoder = JSONDecoder()
  ) async throws -> T {
    let request = try URLRequestBuilder(endpoint: endPoint).build()
    let (data, response) = try await session.data(for: request)
    guard let httpResponse = response as? HTTPURLResponse else {
      throw NetworkError.invalidResponse
    }
    
    guard (200..<299).contains(httpResponse.statusCode) else {
      throw NetworkError.serverError(statusCode: httpResponse.statusCode, response: data)
    }
    
    if httpResponse.statusCode >= 400 {
      throw NetworkError.serverError(statusCode: httpResponse.statusCode, response: data)
    }
    do {
      return try decoder.decode(T.self, from: data)
    } catch {
      throw NetworkError.decodingError(error)
    }
  }
}

///  USE CASE
//
//enum UserAPI {
//  case getUser(id: Int)
//  case createUser(userData: Data)
//}
//
//extension UserAPI: APIEndpoint {
//  var baseURL: URL {
//    URL(string: "https://api.example.com")!
//  }
//  
//  var path: String {
//    switch self {
//    case .getUser(let id):
//      return "/users/\(id)"
//    case .createUser:
//      return "/users"
//    }
//  }
//  
//  var method: HTTPMethod {
//    switch self {
//    case .getUser(let id):
//      return .GET
//    case .createUser(let userData):
//      return .POST
//    }
//  }
//  
//  var headers: [String : String] {
//    return [
//      "Content-Type": "application/json",
//      "Authorization": "Bearer 123123"
//    ]
//  }
//  
//  var body: Data? {
//    switch self {
//    case .createUser(let userData):
//      return userData
//    default:
//      return nil
//    }
//  }
//  
//  var queryItems: [URLQueryItem] {
//    switch self {
//    case .getUser:
//      return [.init(name: "include", value: "profile, settings")]
//    default:
//      return []
//    }
//  }
//}
//
//struct User: Codable {
//  let id: Int
//  let name: String
//  let email: String
//}
//
//class UserService {
//  private let networkManager = NetworkManager()
//  
//  func fetchUser(id: Int) async throws -> User {
//    return try await networkManager.request(UserAPI.getUser(id: id))
//  }
//  
//  func createUser(name: String, email: String) async throws -> User {
//    let newUser = User(id: 0, name: name, email: email)
//    let userData = try JSONEncoder().encode(newUser)
//    return try await networkManager.request(UserAPI.createUser(userData: userData))
//  }
//}
//
//func handleFetchUserError(_ error: Error) async {
//  let service = UserService()
//  do {
//    let user = try await service.fetchUser(id: 1)
//    updateUI(with: user)
//  } catch let error as NetworkError {
//    switch error {
//    case .invalidURL(let string):
//      showAlert()
//    case .invalidResponse:
//      showAlert()
//    case .serverError(let statusCode, let response):
//      showAlert()
//    case .decodingError(let error):
//      showAlert()
//    }
//  }
//}
