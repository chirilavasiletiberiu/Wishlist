//
//  ContentView.swift
//  Wishlist-SwiftData
//
//  Created by tiberiu.chirila on 11.02.2026.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    
    @Query private var wishes: [Wish]
    
    @State private var isAlertShowing = false
    @State private var title: String = ""
    
    var body: some View {
        NavigationStack {
            self.list
        }
    }
    
    var list: some View {
        List {
            ForEach(self.wishes) { wish in
                Text(wish.title)
                    .font(.title.weight(.light))
                    .padding(.vertical, 2)
                    .swipeActions {
                        Button("Delete", role: .destructive) {
                            self.modelContext.delete(wish)
                        }
                    }
            }
        }
        .navigationTitle("Wishlist")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    self.isAlertShowing.toggle()
                } label: {
                    Image(systemName: "plus")
                        .imageScale(.small)
                }
            }
            
            if !self.wishes.isEmpty {
                ToolbarItem(placement: .bottomBar) {
                    Text("\(self.wishes.count) wish\(self.wishes.count > 1 ? "es" : "")")
                }
            }
        }
        .alert("Create a wish", isPresented: $isAlertShowing) {
            TextField("Enter a wish", text: $title)
            Button {
                if !self.title.isEmpty {
                    self.modelContext.insert(Wish(title: self.title))
                }
                self.title = ""
            } label: {
                Text("Save")
            }
        }
        .overlay {
            if self.wishes.isEmpty {
                ContentUnavailableView("My Wishlist", systemImage: "heart.circle", description: Text("No wishes yet. Add one to get started."))
            }
        }
    }
}

#Preview("List with Sample Data") {
    let container = try! ModelContainer(for: Wish.self,
                                        configurations: ModelConfiguration(isStoredInMemoryOnly: true))
    container.mainContext.insert(Wish(title: "Master SwiftData"))
    container.mainContext.insert(Wish(title: "Buy new Iphone"))
    container.mainContext.insert(Wish(title: "Practice latine dances"))
    container.mainContext.insert(Wish(title: "Travel to Europe"))
    container.mainContext.insert(Wish(title: "Make a positive impact"))
    
    return ContentView()
        .modelContainer(container)
}

#Preview {
    ContentView()
        .modelContainer(for: Wish.self, inMemory: true)
}
