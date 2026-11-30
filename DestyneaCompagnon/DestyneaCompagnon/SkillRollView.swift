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
    
    @ViewBuilder
    private var content: some View {
        Form {
            skillSection
            resultSection
            karmaPurseSection
        }
    }
    
    private var skillSection: some View {
        Section("Compétence") {
            Stepper("Score :", value: $viewModel.score, in: 1...100)
            Button("Lancer le d100", action: {
                viewModel.roll()
            })
        }
    }
    
    private var resultSection: some View {
        Section("Résultat") {
            if let result = viewModel.lastResult {
                LabeledContent("Rang", value: result.outcome.displayName)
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
