//
//  SkillRoll+DisplayName.swift
//  DestyneaCore
//

public extension Check.Outcome {
    var displayName: String {
        switch self {
        case .criticalSuccess: return "Réussite critique"
        case .success: return "Réussite"
        case .failure: return "Échec"
        case .criticalFailure: return "Échec critique"
        }
    }
}

public extension KarmaCoin {
    var displayName: String {
        switch self {
        case .copper: return "Cuivre"
        case .silver: return "Argent"
        case .gold: return "Or"
        }
    }
}
