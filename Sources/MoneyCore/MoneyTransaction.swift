//
//  MoneyTransaction.swift
//  MoneyCore
//
//  Created by Mousa, Anastasia on 2/12/26.
//

import Foundation

public struct MoneyTransaction: Equatable, Identifiable, Sendable {
    public let id: UUID
    public let amount: Money
    public let date: Date
    public let type: TransactionType
    public let category: TransactionCategory
    public let note: String?

    public init(
        id: UUID = UUID(),
        amount: Money,
        date: Date,
        type: TransactionType,
        category: TransactionCategory,
        note: String? = nil
    ) {
        self.id = id
        self.amount = amount
        self.date = date
        self.type = type
        self.category = category
        self.note = note
    }
}
