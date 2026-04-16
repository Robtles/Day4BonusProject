//
//  EKEventStore+Extension.swift
//  Day4BonusProject
//
//  Created by Rob on 16/04/2026.
//

import EventKit
import Foundation

extension EKEventStore {
    var nextEvent: EKEvent? {
        let calendars = calendars(for: .event)
        
        let now = Date()
        let oneDayLater = Calendar.current.date(byAdding: .day, value: 1, to: now)!
        
        let predicate = predicateForEvents(
            withStart: now,
            end: oneDayLater,
            calendars: calendars
        )
        
        let events = events(matching: predicate)
         
        return events.sorted(by: { $0.startDate < $1.startDate }).first
    }
}
