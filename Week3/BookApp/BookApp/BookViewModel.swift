//
//  BookViewModel.swift
//  BookApp
//
//  Created by Jaindu Gajanayake on 2025-10-17.
//

import Foundation
import Combine

struct Book: Identifiable {
    let id = UUID()
    let title: String
    let author: String
    let summary: String
}

class BookViewModel: ObservableObject {
    @Published var books: [Book] = [
        Book(title: "ABC", author: "john", summary: "feefefefef"),
        Book(title: "BCD", author: "john", summary: "fefefefefefer"),
        Book(title: "CDE", author: "john", summary: "fefefrerferg"),
        Book(title: "DEF", author: "john", summary: "erfeferferferferff")
    ]
    
    func addBook(title: String, author: String, summary: String) {
        let newBook = Book(title: title, author: author, summary: summary)
        books.append(newBook)
    }
}
