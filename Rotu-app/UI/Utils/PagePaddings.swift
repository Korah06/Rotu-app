//
//  PagePaddings.swift
//  Rotu-app
//
//  Created by Mario Espasa Planells on 04/12/2026.
//

struct PagePaddings{
    enum All: Double{
        case lowest = 4
        case low = 8
        case mediumLow = 10
        case medium = 12
        case normal = 15
        case high = 20
    }

    enum Horizontal: Double{
        case lowest = 5
        case low = 10
        case normal = 20
        case high = 30
    }

    enum Vertical: Double{
        case lowest = 5
        case low = 10
        case normal = 20
        case high = 30
    }


    enum Component: Double{
        case low = 2
    }
}
