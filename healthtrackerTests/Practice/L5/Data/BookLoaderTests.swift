//
//  BookLoaderTests.swift
//  healthtrackerTests
//
//  Created by wanderhoward on 12/5/26.
//

import Foundation
import Testing

@testable import healthtracker

struct BookLoaderTests {
    @Test func 책_JSON을_도메인으로_읽는다() throws {
        let json = """
            [{ "id": 1, "title": "클린 코드", "author": "로버트 마틴", "pages": 584, "series": null }]
        """
        
        let books = try BookLoader.decode(Data(json.utf8))
        #expect(books == [Book(id: 1, title: "클린 코드", author: "로버트 마틴", pages: 584, series: nil)])
    }
    
    @Test func 필수_필드가_없다면_디코딩_에러를_던진다() {
        let json = "[{ \"id\": 1 }]"
        #expect(throws: DecodingError.self) {
            try BookLoader.decode(Data(json.utf8))
        }
    }
    
    @Test func 번들의_Books_json을_읽는다() throws {
        let books = try BookLoader().books()
        
        #expect(books.count == 2)
        #expect(books.first?.title == "클린 코드")
    }
    
    @Test func 번들에_파일이_없으면_fileNotFound를_던진다() throws {
        let emptyBundle = try #require(Bundle(path: NSTemporaryDirectory()))
        let loader = BookLoader(bundle: emptyBundle)
        
        #expect(throws: BookLoaderError.fileNotFound("Books.json")) {
            try loader.books()
        }
    }
}
