//
//  ContentView.swift
//  ShoppingList
//
//  Created by Refik Adilcan Eğilmez on 2026-07-16.
//

import SwiftUI

struct Item: Identifiable, Codable {
    var id = UUID()
    var title: String
    var isCompleted: Bool
}

struct ContentView: View {
    @State private var items: [Item] = []
    @State private var newItem: String = ""
    @FocusState private var newItemFocus: Bool
    
    func deleteItem(at offsets: IndexSet) {
        items.remove(atOffsets: offsets)
        save()
    }
    func save() {
        let encoder = JSONEncoder()
        if let encoded = try? encoder.encode(items) {
            UserDefaults.standard.set(encoded, forKey: "items")
        }
    }
    func load() {
        if let data = UserDefaults.standard.data(forKey: "items") {
            let decoder = JSONDecoder()
            if let decoded = try? decoder.decode([Item].self, from: data) {
                items = decoded
            }
        }
    }
    func toggleCompletion(_ item: Item) {
        if let index = items.firstIndex(where: { $0.id == item.id }) {
            items[index].isCompleted.toggle()
            save()
        }
    }
    
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(items) { item in
                    Text(item.title)
                        .font(.title.weight(.light))
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .contentShape(Rectangle())
                        .onTapGesture {toggleCompletion(item)}
                        .strikethrough(item.isCompleted)
                        .italic(item.isCompleted)
                        .foregroundStyle(item.isCompleted ? Color.accentColor : Color.primary)
                }
                .onDelete(perform: deleteItem)
            }
            .navigationTitle("Shopping List")
            .toolbarTitleDisplayMode(.inlineLarge)
            .overlay {
                if items.isEmpty {
                    ContentUnavailableView("Empty List", systemImage: "cart", description: Text("Add some items to the shopping list."))
                }
            }
            .safeAreaInset(edge: .bottom) {
                VStack {
                    TextField("Add an item", text: $newItem)
                        .textFieldStyle(.plain)
                        .padding(12)
                        .background(.tertiary)
                        .clipShape(Capsule())
                        .font(.title3.weight(.light))
                        .focused($newItemFocus)
                    Button {
                        newItemFocus = false
                        let trimmed = newItem.trimmingCharacters(in: .whitespaces)
                        guard !trimmed.isEmpty else { return }
                        items.append(Item(title: trimmed, isCompleted: false))
                        save()
                        newItem = ""
                    } label: {
                        Text("Save")
                            .frame(maxWidth: .infinity)
                            .font(.title3.weight(.bold))
                    }
                    .buttonStyle(.borderedProminent)
                    .controlSize(.large)
                }// : VSTACK
                .padding()
                .background(.bar)
            }
        }// : NAVSTACK
        .onAppear(perform: load)
        .onTapGesture {
            newItemFocus = false
        }
    }
}

#Preview {
    ContentView()
}
