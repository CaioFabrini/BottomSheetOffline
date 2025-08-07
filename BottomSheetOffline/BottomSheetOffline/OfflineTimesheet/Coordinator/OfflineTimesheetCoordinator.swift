//
//  OfflineTimesheetCoordinator.swift
//  BottomSheetOffline
//
//  Created by Caio Fabrini on 07/08/2025.
//

import SwiftUI

class OfflineTimesheetCoordinator {

  private weak var presenter: UIViewController?

  init(presenter: UIViewController) {
    self.presenter = presenter
  }

  func start() {
     let sheetView = OfflineTimesheetBottomSheet()

    presenter?.presentBottomSheet(
      view: sheetView,
      detents: [.medium(), .large()],
      prefersGrabberVisible: true,
      animated: true,
      prefersScrollingExpansion: true
    )

//    presenter?.presentBottomSheet(
//      view: sheetView,
//      detents: [
//        .custom { _ in
//           return 200
//        },
//        .large()
//      ],
//      prefersGrabberVisible: true,
//      animated: true,
//      prefersScrollingExpansion: true
//    )

//    presenter?.presentBottomSheet(
//      view: sheetView,
//      detents: [
//        .custom { context in
//          return context.maximumDetentValue * 0.6
//        },
//        .large()
//      ],
//      prefersGrabberVisible: true,
//      animated: true,
//      prefersScrollingExpansion: true
//    )
  }

}
