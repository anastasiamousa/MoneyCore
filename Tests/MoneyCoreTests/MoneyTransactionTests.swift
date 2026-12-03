//
//  MoneyTransactionTests.swift
//  MoneyCore
//
//  Created by Mousa, Anastasia on 2/12/26.
//

import Foundation
import Testing
@testable import MoneyCore

@Test
func createsExpenseTransaction() {
    let money = Money(amount: 42.50, currency: .eur)
    let transaction = MoneyTransaction(amount: money, date: Date(), type: .expense, category: .groceries, note: "Weekly groceries")

    #expect(transaction.amount == money)
    #expect(transaction.type == .expense)
    #expect(transaction.category == .groceries)
    #expect(transaction.note == "Weekly groceries")
}

@Test
func createsIncomeTransaction() {
    let money = Money(amount: 2500, currency: .eur)
    let transaction = MoneyTransaction(amount: money, date: Date(), type: .income, category: .salary)

    #expect(transaction.type == .income)
    #expect(transaction.category == .salary)
    #expect(transaction.note == nil)
}
