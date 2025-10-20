//
//  ContentView.swift
//  BookApp
//
//  Created by Jaindu Gajanayake on 2025-10-17.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = BookViewModel()
    
    var body: some View {
        NavigationStack {
            ZStack{
                LinearGradient(
                    gradient: Gradient(colors: [Color.blue.opacity(0.2), Color.green.opacity(0.5)]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                    
                )
                .ignoresSafeArea()
                
                VStack(alignment: .leading, spacing: 10) {
                    Text("Book App")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .padding(.horizontal)
                    
                
                    List {
                        Section(header: Text("Book List").font(.headline)) {
                            ForEach(viewModel.books) { book in
                                VStack(alignment: .leading, spacing: 5) {
                                    Text(book.title)
                                        .font(.title3)
                                        .bold()
                                    Text(book.summary)
                                        .font(.subheadline)
                                        .foregroundColor(.gray)
                                }
                                .padding(.vertical, 4)
                            }
                        }
                    }
                    .listStyle(.insetGrouped)
                }
              
                .toolbar {
                    NavigationLink(destination: AddBookView(viewModel: viewModel)) {
                        Image(systemName: "plus")
                    }
                }
                
                
            }
        }
    }
}

#Preview {
    ContentView()
}
