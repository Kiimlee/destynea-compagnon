//
//  Dice.swift
//  DestyneaCore
//
//  Created by Willy Kim on 14/10/2026.
//

public protocol Dice: Sendable {
    func roll() -> D100
}

public struct RandomDice: Dice {
    public init() {}

    public func roll() -> D100 {
        return D100(Int.random(in: D100.range))!   // sûr : la plage garantit une valeur valide
    }
}
