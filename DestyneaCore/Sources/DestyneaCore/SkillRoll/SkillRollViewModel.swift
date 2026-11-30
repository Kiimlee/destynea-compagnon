//
//  SkillRollViewModel.swift
//  DestyneaCore
//
//  Created by Willy Kim on 30/11/2026.
//

import Observation

public struct SkillRollResult: Equatable, Sendable {
    public let roll: Int
    public let outcome: Check.Outcome
    public let earnedCoin: KarmaCoin?
}

@MainActor
@Observable
public final class SkillRollViewModel {
    public var score: Int = 50
    public private(set) var lastResult: SkillRollResult?
    public private(set) var purse = KarmaPurse()
    private let dice: any Dice
    
    public init(dice: any Dice = RandomDice()) {
        self.dice = dice
    }
    
    public func roll() {
        let roll = dice.roll()
        let result = Check.resolve(roll: roll, score: score)
        let coin = KarmaCoin.earned(roll: roll, score: score)
        if let coin {
            purse.add(coin)
        }
        lastResult = SkillRollResult(roll: roll.value, outcome: result, earnedCoin: coin)
    }
}
