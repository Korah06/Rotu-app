//
//  Router.swift
//  Rotu-app
//
//  Created by Mario Espasa Planells on 04/12/2026.
//

import Observation

@Observable
final class Router {
    var selectedTab: Route = .home

    func select(_ route: Route) {
        selectedTab = route
    }
}
