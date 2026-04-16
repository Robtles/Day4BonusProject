//
//  ViewController+UI.swift
//  Day4BonusProject
//
//  Created by Rob on 16/04/2026.
//

import Combine
import UIKit

extension ViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .white
        
        let config = UIButton.Configuration.filled()
        button.configuration = config
        button.translatesAutoresizingMaskIntoConstraints = false
        updateButtonTitle()
        button.addTarget(self, action: #selector(buttonTapped), for: .touchUpInside)
        
        view.addSubview(button)
        
        NSLayoutConstraint.activate([
            button.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            button.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
  
        Publishers.CombineLatest(
            $isNotificationAuthorizationGranted,
            $isFullEventsAuthorizationGranted
        )
        .receive(on: DispatchQueue.main)
        .sink { [weak self] notificationsAuthorized, fullEventsAuthorized in
            guard let self else { return }
            
            buttonAction = isNotificationAuthorizationGranted && isFullEventsAuthorizationGranted ?
                .prepareNotification :
                .requestAccess
        }
        .store(in: &cancellables)
    }
    
    @objc private func buttonTapped() {
        switch buttonAction {
        case .requestAccess:
            requestAccess()
        case .prepareNotification:
            fetchEvents()
        }
    }
    
    func updateButtonTitle() {
        let title: String
        
        switch buttonAction {
        case .requestAccess:
            title = "REQUEST ACCESS"
        case .prepareNotification:
            title = "SCHEDULE NOTIFICATION"
        }
        
        button.setTitle(title, for: .normal)
    }
}
