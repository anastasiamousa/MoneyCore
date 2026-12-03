//
//  TransactionCalculator.swift
//  MoneyCore
//
//  Created by Mousa, Anastasia on 2/12/26.
//

import Foundation

public struct TransactionCalculator {
    
    public init() {}
    
    public func totalIncome(from transactions: [MoneyTransaction], currency: Currency) -> Money {
        total(from: transactions, type: .income, currency: currency)
    }
    
    public func totalExpenses(from transactions: [MoneyTransaction], currency: Currency) -> Money {
        total(from: transactions, type: .expense, currency: currency)
    }
    
    public func balance(from transactions: [MoneyTransaction], currency: Currency) -> Money {
        let income = totalIncome(from: transactions, currency: currency)
        let expenses = totalExpenses(from: transactions, currency: currency)
        
        return Money(amount: income.amount - expenses.amount, currency: currency)
    }
    
    private func total(from transactions: [MoneyTransaction], type: TransactionType, currency: Currency) -> Money {
        let amount = transactions.filter { $0.type == type && $0.amount.currency == currency }
            .reduce(Decimal.zero) { $0 + $1.amount.amount }
        
        return Money(amount: amount, currency: currency)
    }
}
