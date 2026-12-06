//
//  BookDTO.swift
//  healthtracker
//
//  Created by wanderhoward on 12/5/26.
//

nonisolated struct BookDTO: Decodable {
    let id: Int
    let title: String
    let author: String
    let pages: Int
    let series: String?
    
    func toDomain() -> Book {
        Book(id: id, title: title, author: author, pages: pages, series: series)
    }
}
