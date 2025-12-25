//
//  LocalCache.swift
//  NetworkModule
//
//  Created by Fahrettin Gölcük on 6.08.2025.
//

import Foundation

public protocol LocalCacheWorking {
  func addCache<T: NSObject>(_ value: T, for key: String)
  func getCache<T: NSObject>(for key: String) -> T?
  func removeCache(for key: String)
  func removeAllCache()
}

public final class LocalCacheWorker: LocalCacheWorking {
  private var cache: NSCache<NSString, NSObject> = .init()
  @MainActor public static let shared: LocalCacheWorking = LocalCacheWorker()
  private init() {}
  
  public func addCache<T: NSObject>(_ value: T, for key: String) {
    if !isCached(for: key) {
      cache.setObject(value, forKey: key as NSString)
    }
  }
  
  public func removeCache(for key: String) {
    cache.removeObject(forKey: key as NSString)
  }
  
  public func removeAllCache() {
    cache.removeAllObjects()
  }
  
  public func getCache<T>(for key: String) -> T? {
    return cache.object(forKey: key as NSString) as? T
  }
  
  private func isCached(for key: String) -> Bool {
    return cache.object(forKey: key as NSString) != nil
  }
}
