//
//  SkillRollView.swift
//  DestyneaCore
//
//  Created by Willy Kim on 30/11/2026.
//

import SwiftUI
import DestyneaCore

struct SkillRollView: View {
    @State private var viewModel: SkillRollViewModel
    
    init(viewModel: SkillRollViewModel) {
        _viewModel = State(initialValue: viewModel)
    }
    
    var body: some View {
        NavigationStack {
            content
                .navigationTitle("Jet de compétence")
        }
    }
    
    private var content: some View {
        Form {
            skillSection
            resultSection
            karmaPurseSection
        }
    }
    
    private var skillSection: some View {
        Section("Compétence") {
            Stepper("Score : \(viewModel.score)", value: $viewModel.score, in: 1...100)
            Button("Lancer le d100", action: {
                viewModel.roll()
            })
        }
    }
    
    @ViewBuilder
    private var resultSection: some View {
        if let result = viewModel.lastResult {
            Section("Résultat") {
                LabeledContent("Issue", value: result.outcome.displayName)
                LabeledContent("Dé", value: "\(result.roll)")
                LabeledContent("Pièce gagnée", value: result.earnedCoin?.displayName ?? "Aucune")
            }
        }
    }

    private var karmaPurseSection: some View {
        Section("Bourse de karma") {
            ForEach(KarmaCoin.allCases, id: \.self) { coinCase in
                LabeledContent(coinCase.displayName, value: "\(viewModel.purse.count(of: coinCase))")
            }
        }
    }
}
