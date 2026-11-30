//
//  SkillRollViewModelTests.swift
//  DestyneaCore
//

import Testing
@testable import DestyneaCore

@MainActor
private func viewModel(rolling value: Int, score: Int = 50) throws -> SkillRollViewModel {
    let viewModel = SkillRollViewModel(dice: LoadedDice(value: try #require(D100(value))))
    viewModel.score = score
    return viewModel
}

@MainActor
@Test func startsWithoutResultAndEmptyPurse() {
    let viewModel = SkillRollViewModel(dice: RandomDice())

    #expect(viewModel.score == 50)
    #expect(viewModel.lastResult == nil)
    #expect(KarmaCoin.allCases.allSatisfy { viewModel.purse.count(of: $0) == 0 })
}

@MainActor
@Test func rollUnderScoreIsASuccessWithoutCoin() throws {
    let viewModel = try viewModel(rolling: 30, score: 50)

    viewModel.roll()

    #expect(viewModel.lastResult == SkillRollResult(roll: 30, outcome: .success, earnedCoin: nil))
    #expect(KarmaCoin.allCases.allSatisfy { viewModel.purse.count(of: $0) == 0 })
}

@MainActor
@Test func lowRollIsACriticalSuccess() throws {
    let viewModel = try viewModel(rolling: 3)

    viewModel.roll()

    #expect(viewModel.lastResult?.outcome == .criticalSuccess)
}

@MainActor
@Test func failureEarnsACoinAndPutsItInThePurse() throws {
    let viewModel = try viewModel(rolling: 70, score: 50)

    viewModel.roll()

    #expect(viewModel.lastResult == SkillRollResult(roll: 70, outcome: .failure, earnedCoin: .silver))
    #expect(viewModel.purse.count(of: .silver) == 1)
}

@MainActor
@Test func criticalFailureEarnsGold() throws {
    let viewModel = try viewModel(rolling: 98)

    viewModel.roll()

    #expect(viewModel.lastResult == SkillRollResult(roll: 98, outcome: .criticalFailure, earnedCoin: .gold))
    #expect(viewModel.purse.count(of: .gold) == 1)
}

@Test(arguments: [
    (Check.Outcome.criticalSuccess, "Réussite critique"),
    (.success, "Réussite"),
    (.failure, "Échec"),
    (.criticalFailure, "Échec critique"),
])
func outcomeDisplayNamesAreInFrench(outcome: Check.Outcome, displayName: String) {
    #expect(outcome.displayName == displayName)
}

@Test(arguments: [(KarmaCoin.copper, "Cuivre"), (.silver, "Argent"), (.gold, "Or")])
func coinDisplayNamesAreInFrench(coin: KarmaCoin, displayName: String) {
    #expect(coin.displayName == displayName)
}
