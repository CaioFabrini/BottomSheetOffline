//
//  ViewController.swift
//  BottomSheetOffline
//
//  Created by Caio Fabrini on 07/08/2025.
//

import UIKit

// MARK: - MVVM-C

// Model -> Responsável por representar os dados da aplicação
// Pode ser um modelo vindo da API ou de um banco de dados

// View -> Responsável por exibir interface e interação do usuário.
// No UIKit a view se chama UIViewController ou View no SwiftUI
// A view deve ser algo BURRA, pois ela não deve conter logicas

// ViewModel -> Faz o entre meio da View para a Model
// Contem a logica de exibição e manipulação de dados
// Ela contem os objetos
// Pode fazer chamadas de rede/serviço ou delegar isso para outra camada de serviço

// Coordinator
// Responsável por coordenar a navegação entre telas
// Remove a responsabilidade da ViewController de apresentar outras telas

class HomeViewController: UIViewController {

  // VIEW CODE -> criar os elementos de forma 100% programatica, ou seja criar o elemento e configurar suas caracteristicas e suas CONSTRAINTS
  lazy var openBottomSheetButton: UIButton = {
    let button = UIButton()
    button.translatesAutoresizingMaskIntoConstraints = false
    button.setTitle("Abrir Bottom Sheet", for: .normal)
    button.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .bold)
    button.setTitleColor(.black, for: .normal)
    button.backgroundColor = .white
    button.clipsToBounds = true
    button.layer.cornerRadius = 8
    button.addTarget(self, action: #selector(tappedShowBottomSheet), for: .touchUpInside)
//    button.addTarget(self, action: #selector(tappedShowBottomSheet), for: .touchDown)
//    button.addTarget(self, action: #selector(tappedShowBottomSheet), for: .menuActionTriggered)
    return button
  }()

  @objc func tappedShowBottomSheet() {
     let coordinator = OfflineTimesheetCoordinator(presenter: self)
     coordinator.start()
  }

  // Ele é primeiro método disparado do ciclo de vida!
  // Utilizamos ele para configurar os nossos elementos
  // Como cor, fonte, etc...
  // Configurar protocol
  // OBS: Esse metodo dispara UMA UNICA VEZ NA VIDA DA TELA!!
  override func viewDidLoad() {
    super.viewDidLoad()
    view.backgroundColor = .orange
    setupLayout()
  }

  func setupLayout() {
    view.addSubview(openBottomSheetButton)
    NSLayoutConstraint.activate([
      openBottomSheetButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
      openBottomSheetButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
    ])
  }

  // TODA A VEZ QUE MINHA TELA VAI APARECER ELE É DISPARADO (quando voltar na tela, ele vai disparar novamente!)
  override func viewWillAppear(_ animated: Bool) {
    super.viewWillAppear(animated)

  }

  override func viewDidAppear(_ animated: Bool) {

  }

  override func viewWillDisappear(_ animated: Bool) {

  }

  override func viewDidDisappear(_ animated: Bool) {

  }
}

