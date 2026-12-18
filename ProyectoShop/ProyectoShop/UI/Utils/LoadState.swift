//
//  LoadState.swift
//  ProyectoShop
//
//  Created by user301697 on 10/7/26.
//

import Foundation

enum LoadState<Value>{
    case loading
    case loaded(Value)
    case failed(String)
}
