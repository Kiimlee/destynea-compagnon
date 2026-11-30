//
//  KarmaPurse.swift
//  DestyneaCore
//
//  Created by Willy Kim on 16/10/2026.
//

public enum KarmaPurseError: Error, Equatable {
    case coinNotOwned(KarmaCoin)
}

public struct KarmaPurse: Sendable {
    private var coins: [KarmaCoin] = []

    public init() {}
    
    public mutating func add(_ coin: KarmaCoin) {
        guard count(of: coin) < coin.purseLimit else { return }
        coins.append(coin)
    }
    
    public mutating func spend(_ requested: [KarmaCoin]) throws -> Int {
        var remaining = coins
        var total = 0

        for coin in requested {
            guard let index = remaining.firstIndex(of: coin) else { throw KarmaPurseError.coinNotOwned(coin) }
            remaining.remove(at: index)
            total += coin.bonus
        }

        coins = remaining
        return total
    }
    
    public mutating func loseUnusedCoins() {
        coins.removeAll()
    }
    
    public func count(of coin: KarmaCoin) -> Int {
        return coins.count(where: { $0 == coin })
    }
}
