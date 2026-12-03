//
//  MoneyTransactionCalculatorTests.swift
//  MoneyCore
//
//  Created by Mousa, Anastasia on 2/12/26.
//

import Foundation
import Testing
@testable import MoneyCore

@Test
func calculatesTotalIncome() {
    let transactions = [
        MoneyTransaction(amount: Money(amount: 2000, currency: .eur), date: Date(), type: .income,category: .salary),
        MoneyTransaction(amount: Money(amount: 500, currency: .eur), date: Date(), type: .income, category: .other)
    ]

    let calculator = TransactionCalculator()
    let result = calculator.totalIncome(from: transactions, currency: .eur)

    #expect(result.amount == 2500)
    #expect(result.currency == .eur)
}

//expenses
@Test
func calculatesTotalExpenses() {
    let transactions = [
        MoneyTransaction(amount: Money(amount: 50, currency: .eur), date: Date(), type: .expense, category: .groceries),
        MoneyTransaction(amount: Money(amount: 20, currency: .eur), date: Date(), type: .expense, category: .transport)
    ]

    let calculator = TransactionCalculator()
    let result = calculator.totalExpenses(from: transactions, currency: .eur)

    #expect(result.amount == 70)
}

//balance
@Test
func calculatesBalance() {
    let transactions = [
        MoneyTransaction(amount: Money(amount: 1000, currency: .eur), date: Date(), type: .income, category: .salary),
        MoneyTransaction(amount: Money(amount: 300, currency: .eur), date: Date(), type: .expense, category: .bills)
    ]

    let calculator = TransactionCalculator()
    let result = calculator.balance(from: transactions, currency: .eur)

    #expect(result.amount == 700)
}

//multi-currencies cases
@Test
func ignoresTransactionsFromOtherCurrencies() {
    let transactions = [
        MoneyTransaction(amount: Money(amount: 1000, currency: .eur), date: Date(), type: .income, category: .salary),
        MoneyTransaction(amount: Money(amount: 500, currency: .usd), date: Date(), type: .income, category: .other)
    ]

    let calculator = TransactionCalculator()
    let result = calculator.totalIncome(from: transactions, currency: .eur)

    #expect(result.amount == 1000)
    #expect(result.currency == .eur)
}
