//
//  BestiarySection.swift
//  DestyneaCore
//

public struct BestiarySection: Identifiable, Equatable, Sendable {
    public let rank: CreatureType?
    public let creatures: [Creature]

    public var id: String { rank?.displayName ?? "all" }
}
