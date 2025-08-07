//
//  OfflineTimesheetBottomSheet.swift
//  BottomSheetOffline
//
//  Created by Caio Fabrini on 07/08/2025.
//

import SwiftUI

struct OfflineTimesheetBottomSheet: View {

  @ObservedObject var viewModel: OfflineTimesheetViewModel = OfflineTimesheetViewModel()

    var body: some View {
      ScrollView {
        VStack(alignment: .leading, spacing: 16) {
           Text("You're back online")
            .font(.title3)
            .bold()
            .multilineTextAlignment(.leading)
            .padding(.top, 10)

          Text("While offline, you added [\(viewModel.timesheet.count)] timesheets] for today with a total hour of 21h 38m.\n\n Complete the missing info before we share these timesheets with your employer.")
            .font(.subheadline)
            .foregroundStyle(Color.black)
            .multilineTextAlignment(.leading)

        }
        .padding()
      }
    }

  //      ForEach(viewModel.timesheet, id: \.self) { item in
  //        Text(item.duration)
  //      }
}

#Preview {
    OfflineTimesheetBottomSheet()
}
