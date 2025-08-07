//
//  Extension+ViewController.swift
//  BottomSheetOffline
//
//  Created by Caio Fabrini on 07/08/2025.
//

import SwiftUI

extension UIViewController {
  func presentBottomSheet<Content: View>(
    view: Content,
    detents: [UISheetPresentationController.Detent],
    prefersGrabberVisible: Bool,
    animated: Bool,
    prefersScrollingExpansion: Bool
  ) {
    let hostController = UIHostingController(rootView: view)
    hostController.modalPresentationStyle = .pageSheet

    if let sheet = hostController.sheetPresentationController {
      sheet.detents = detents
      sheet.prefersGrabberVisible = prefersGrabberVisible
      sheet.prefersScrollingExpandsWhenScrolledToEdge = prefersScrollingExpansion
    }

    self.present(hostController, animated: animated)
  }
}
