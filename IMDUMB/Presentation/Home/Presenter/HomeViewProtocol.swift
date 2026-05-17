//
//  HomeViewProtocol.swift
//  IMDUMB
//
//  Created by Diego Pacheco on 17/05/26.
//

import Foundation

protocol HomeViewProtocol: AnyObject {

    func reloadGenres()
    func reloadGenre(at index: Int)
    func showError(message: String)
    func reloadHomeState()
    
}
