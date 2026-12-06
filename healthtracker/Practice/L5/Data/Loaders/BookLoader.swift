//
//  BookLoader.swift
//  healthtracker
//
//  Created by wanderhoward on 12/5/26.
//

import Foundation

struct BookLoader {
    var bundle: Bundle = .main
    
    func books() throws -> [Book] {
        guard let url = bundle.url(forResource: "Books", withExtension: "json") else {
            throw BookLoaderError.fileNotFound("Books.json")
        }
        
        let data = try Data(contentsOf: url)
        return try Self.decode(data)
    }
    
    static func decode(_ data: Data) throws -> [Book] {
        let dtos = try JSONDecoder().decode([BookDTO].self, from: data)
        return dtos.map { $0.toDomain() }
    }
}
