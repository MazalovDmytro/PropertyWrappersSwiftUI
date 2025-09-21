//
//  FetchRequestDemo.swift
//  PropertyWrappersSwiftUI
//
//  Created by Dmytro Mazalov on 21.09.2025.
//

import SwiftUI
import CoreData

struct FetchRequestDemo: View {
    @Environment(\.managedObjectContext) private var ctx
    
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(key: "addedAt", ascending: false)],
        animation: .default
    )
    private var songs: FetchedResults<Song>
    
    var body: some View {
        List {
            ForEach(songs) { song in
                VStack(alignment: .leading) {
                    Text(song.title).font(.headline)
                    Text("Added at: \(song.addedAt.formatted())").font(.caption)
                }
            }
        }
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button("Add") { add() }
                    .padding(.horizontal, 20)
                    .frame(height: 56)
                    .glassEffect()
            }
        }
        .navigationTitle("@FetchRequest (Core Data)")
    }
    
    private func add() {
        let s = Song(context: ctx)
        s.title = "Song #\(Int.random(in: 10...99))"
        s.addedAt = Date()
        try? ctx.save()
    }
}

extension Song: Identifiable { }
