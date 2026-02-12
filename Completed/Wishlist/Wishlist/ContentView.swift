//
//  CREDO ACADEMY ♥ DESIGN AND CODE
//  SwiftUI • SwiftData • Apple Intelligence • UI/UX Design • Apple AR
//  https://credo.academy
//  Created by Robert Petras
//

import SwiftUI
import SwiftData

struct ContentView: View {
  @Environment(\.modelContext) private var modelContext
  @Query private var wishes: [Wish]
  
  @State private var isAlertShowing: Bool = false
  @State private var title: String = ""
  
  var body: some View {
    NavigationStack {
      List {
        ForEach(wishes) { wish in
          Text(wish.title)
            .font(.title.weight(.light))
            .padding(.vertical, 2)
            .swipeActions {
              Button("Delete", role: .destructive) {
                modelContext.delete(wish)
              }
            }
        }
      } //: LIST
      .navigationTitle("Wishlist")
      .toolbarTitleDisplayMode(.inlineLarge) // TODO: - NEW CODE
      .toolbar {
        ToolbarItem(placement: .topBarTrailing) {
          Button {
            isAlertShowing.toggle()
          } label: {
            Image(systemName: "plus")
              .imageScale(.large)
          }
        }

        if wishes.isEmpty != true {
          ToolbarItem(placement: .bottomBar) {
            Text("\(wishes.count) wish\(wishes.count > 1 ? "es" : "")")
              .fixedSize(horizontal: true, vertical: false) // TODO: - NEW CODE
              .padding(.horizontal) // TODO: - NEW CODE
          }
        }
      }
      .alert("Create a new wish", isPresented: $isAlertShowing) {
        TextField("Enter a wish", text: $title)
        
        Button(role: .confirm) {
          modelContext.insert(Wish(title: title))
          title = ""
        } label: {
          Text("Save")
        }
        .disabled(title.isEmpty) // TODO: - NEW CODE
      }
      .overlay {
        if wishes.isEmpty {
          ContentUnavailableView("My Wishlist", systemImage: "heart.circle", description: Text("No wishes yet. Add one to get started."))
        }
      }
    }
  }
}

#Preview("List with Sample Data") {
  let container = try! ModelContainer(for: Wish.self, configurations: ModelConfiguration(isStoredInMemoryOnly: true))
  
  container.mainContext.insert(Wish(title: "Master SwiftData"))
  container.mainContext.insert(Wish(title: "Buy a new iPhone"))
  container.mainContext.insert(Wish(title: "Practice latin dances"))
  container.mainContext.insert(Wish(title: "Travel to Europe"))
  container.mainContext.insert(Wish(title: "Make a positive impact"))
  
  return ContentView()
    .modelContainer(container)
}

#Preview("Empty List") {
  ContentView()
    .modelContainer(for: Wish.self, inMemory: true)
}
