//
//  URLRequestBuilder.swift
//  NetworkModule
//
//  Created by Fahrettin Gölcük on 29.07.2025.
//

import Foundation

struct URLRequestBuilder {
  private let endpoint: APIEndpoint
  
  init(endpoint: APIEndpoint) {
    self.endpoint = endpoint
  }
  
  func build() throws -> URLRequest {
    guard var components = URLComponents(url: endpoint.baseURL.appendingPathComponent(endpoint.path), resolvingAgainstBaseURL: true) else {
      throw NetworkError.invalidURL("Invalid base URL or path.")
    }
    
    if !endpoint.queryItems.isEmpty {
      components.queryItems = endpoint.queryItems
    }
    
    guard let url = components.url else {
      throw NetworkError.invalidURL("Failed to construct URL from components.")
    }
    
    var urlRequest = URLRequest(url: url)
    urlRequest.httpMethod = endpoint.method.rawValue
    urlRequest.allHTTPHeaderFields = endpoint.headers
    
    if let body = endpoint.body {
      urlRequest.httpBody = body
    }
    
    return urlRequest
  }
}
