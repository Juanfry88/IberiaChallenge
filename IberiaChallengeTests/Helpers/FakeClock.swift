//
//  FakeClock.swift
//  IberiaChallenge
//
//  Created by Juan Francisco Sánchez López on 09/12/2026.
//
import Foundation
import Synchronization

final class FakeClock: Sendable {
    
    private let current: Mutex<Date>
    
    init(now: Date = Date(timeIntervalSince1970: 0) ) {
        self.current = Mutex(now)
    }
    
    func now() -> Date {
        current.withLock{ $0 }
    }
    
    func advance(by seconds: TimeInterval) {
        current.withLock{ $0 = $0.addingTimeInterval(seconds) }
    }
    
}
