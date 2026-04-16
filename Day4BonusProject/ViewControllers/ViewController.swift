//
//  ViewController.swift
//  Day4BonusProject
//
//  Created by Rob on 16/04/2026.
//

import Combine
import UIKit
import EventKit
import UserNotifications

enum ButtonAction {
    case requestAccess
    case prepareNotification
}

final class ViewController: UIViewController {
    
    var cancellables = Set<AnyCancellable>()
    
    let button = UIButton()
    
    @Published var isFullEventsAuthorizationGranted = false
    @Published var isNotificationAuthorizationGranted = false
    
    var buttonAction: ButtonAction = .requestAccess {
        didSet {
            updateButtonTitle()
        }
    }
    
    // TODO: Étape 1
    // Utiliser le UNUserNotificationCenter pour demander l'autorisation d'afficher des
    // notifications locales en utilisant l'option .alert, puis mettre à jour le flag
    // correspondant et enchaîner avec la permission pour les événements du Calendrier
    func requestAccess() {

    }
    
    // TODO: Étape 2
    // Utiliser un EKEventStore (de EventKit) pour demander l'autorisation d'accéder à
    // tous les événements, puis mettre à jour le flag correspondant
    // PS : attention à la permission nécessaire !
    func requestFullEventsPermissionAccess() {

    }
        
    // TODO: Étape 3
    // Vérifier s'il existe un événement futur dans le Calendrier (cf. EKEventStore+Extension)
    // et si oui, programmer une notification avec le titre de cet événement
    func fetchEvents() {

    }

    // TODO: Étape 4
    // - Créer une notification (UNMutableNotificationContent)
    // - Puis un déclencheur la programmant pour dans 5 secondes (UNTimeIntervalNotificationTrigger)
    // - Créer une requête à partir de cette notification et ce déclencheur
    // - Programmer cette requête pour l'envoyer
    func scheduleNotification(for event: EKEvent) {

    }
}
