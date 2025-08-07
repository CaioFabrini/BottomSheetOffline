//
//  OfflineTimesheetViewModel.swift
//  BottomSheetOffline
//
//  Created by Caio Fabrini on 07/08/2025.
//

import Foundation

class OfflineTimesheetViewModel: ObservableObject {

  @Published var timesheet: [Timesheet] = []
  @Published var isError: Bool = false


  init() {
    isError = true
    timesheet = [
      Timesheet(duration: "2h 0m", period: "09:00 – 11:00", isMissingInfo: true),
      Timesheet(duration: "1h 30m", period: "13:00 – 14:30", isMissingInfo: true),
      Timesheet(duration: "4h 15m", period: "15:00 – 19:15", isMissingInfo: true)
    ]
  }
}

