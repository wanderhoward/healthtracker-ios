//
//  ResourceDataError.swift
//  healthtracker
//
//  Created by wanderhoward on 12/6/26.
//


enum ResourceDataError: Error, Equatable {
    case fileNotFound(String)
}