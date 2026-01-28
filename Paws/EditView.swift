//
//  EditView.swift
//  Paws
//
//  Created by students on 28/01/26.
//

import SwiftUI
import SwiftData

struct EditView: View {
    @Bindable var pet: Pet
    var body: some View {
        EditView()
    }
}
#Preview {
  NavigationStack {
    do {
      let configuration = ModelConfiguration(isStoredInMemoryOnly: true)
      let container = try ModelContainer(for: Pet.self, configurations: configuration)
      let sampleData = Pet(name: "Tommy")
      
      return EditView(pet: sampleData)
        .modelContainer(container)
    } catch {
      fatalError("Could not load preview data. \(error.localizedDescription)")
    }
  }
}
