//
//  NetworkError.swift
//  NetworkModule
//
//  Created by Fahrettin Gölcük on 29.07.2025.
//

import Foundation

public enum NetworkError: Error, LocalizedError {
  case invalidURL(String)
  case invalidResponse
  case serverError(statusCode: Int, response: Data?)
  case decodingError(Error)
  
  public var errorDescription: String? {
    switch self {
    case .invalidURL(let message):
      return "Invalid URL:\(message)"
    case .invalidResponse:
      return "Invalid HTTP response"
    case .serverError(statusCode: let code, _):
      return "The server returned a status code of \(code)"
    case .decodingError(let error):
      return "Failed to decode the response: \(error.localizedDescription)"
    }
  }
}
