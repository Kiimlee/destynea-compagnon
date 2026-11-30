//
//  D100.swift
//  DestyneaCore
//
//  Created by Willy Kim on 13/10/2026.
//

public struct D100: Equatable, Sendable {
    public static let range = 1...100
    public let value: Int

    public init?(_ value: Int) {
        guard Self.range.contains(value) else { return nil }
        self.value = value
    }
}
