//
//  ContentView.swift
//  StudentList
//
//  Created by Lubelihle Ndlovu on 2025/06/23.
//


import SwiftUI

struct ContentView: View {
    var body: some View {
        StudentListView()
                     .navigationTitle("Students")
                     .toolbar {
                         ToolbarItem(placement: .navigationBarTrailing) {
                             NavigationLink(destination: Settings()) {
                                 Image(systemName: "gearshape.fill")
                                     .font(.title2)
                             }
                         }
                     }
             }
         }
     
        

