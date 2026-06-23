//
//  DateHelper.swift
//  urbancanvas
//
//  Created by Apprenant154 on 22/06/2026.
//

import Foundation

func DateHelper(_ year: Int, _ month: Int, _ day: Int) -> Date {
    Calendar.current.date(
        from: DateComponents(year: year, month: month, day: day)
    ) ?? Date()
}

func formatDate(_ date: Date) -> String {
    date.formatted(
        .dateTime
            .day()
            .month(.wide)
            .year()
            .locale(Locale(identifier: "fr_FR"))
    )
}

func formatDateMonthYear(_ date: Date) -> String {
    date.formatted(
        .dateTime
            .month(.wide)
            .year()
            .locale(Locale(identifier: "fr_FR"))
    ).localizedCapitalized
}
