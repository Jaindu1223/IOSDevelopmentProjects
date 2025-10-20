//
//  AddBookView.swift
//  BookApp
//
//  Created by Jaindu Gajanayake on 2025-10-17.
//

//import SwiftUI
//
//struct AddBookView: View {
//    @Environment(\.dismiss) var dismiss
//    @ObservedObject var viewModel: BookViewModel
//    @State private var bookName = ""
//    @State private var author = ""
//    @State private var description = ""
//    
//    var body: some View {
//        NavigationStack {
//            Form {
//                Section(header: Text("Book Details").font(.headline)) {
//                    TextField("Book Name", text: $bookName)
//                    TextField("Author", text: $author)
//                    TextField("Description", text: $description)
//                }
//                
//                Section {
//                    Button("Save Book") {
//                        // ✅ Save logic will go here later
//                        dismiss()
//                    }
//                    .frame(maxWidth: .infinity, alignment: .center)
//                    .disabled(bookName.isEmpty || author.isEmpty || description.isEmpty)
//                }
//            }
//            .navigationTitle("Add Book")
//        }
//    }
//}
//
//#Preview {
////    AddBookView()
//    AddBookView(viewModel: BookViewModel())
//}


//
//  AddBookView.swift
//  BookApp
//
//  Created by Jaindu Gajanayake on 2025-10-17.
//
//
import SwiftUI

struct AddBookView: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var viewModel: BookViewModel
    
    @State private var bookName = ""
    @State private var author = ""
    @State private var description = ""
    
    var body: some View {
        NavigationStack {
            Text("Add Book")
                .font(.largeTitle)
                .fontWeight(.bold)
                .padding(.horizontal)
            
            VStack(alignment: .leading, spacing: 15) {
                                TextField("Book Name", text: $bookName)
                                    .textFieldStyle(.roundedBorder)
                                    .padding(.horizontal)
                                
                                TextField("Author", text: $author)
                                    .textFieldStyle(.roundedBorder)
                                    .padding(.horizontal)
                                
                                TextField("Description", text: $description)
                                    .textFieldStyle(.roundedBorder)
                                    .padding(.horizontal)
                
                Button("Save Book") {
                    if !bookName.isEmpty && !author.isEmpty && !description.isEmpty {
                        viewModel.addBook(title: bookName, author: author, summary: description)
                        dismiss()
                    }
                }
                .frame(maxWidth: .infinity, alignment: .center)
                .disabled(bookName.isEmpty || author.isEmpty || description.isEmpty)
        }
//            
//            Form {
//                Section(header: Text("Book Details").font(.headline)) {
//                    TextField("Book Name", text: $bookName)
//                    TextField("Author", text: $author)
//                    TextField("Description", text: $description)
//                }
//                
//                Section {
//                    Button("Save Book") {
//                        if !bookName.isEmpty && !author.isEmpty && !description.isEmpty {
//                            viewModel.addBook(title: bookName, author: author, summary: description)
//                            dismiss()
//                        }
//                    }
//                    .frame(maxWidth: .infinity, alignment: .center)
//                    .disabled(bookName.isEmpty || author.isEmpty || description.isEmpty)
//                }
//            }
//           
            
        }
    }
}

#Preview {
    // Pass a dummy ViewModel for preview
    AddBookView(viewModel: BookViewModel())
}
