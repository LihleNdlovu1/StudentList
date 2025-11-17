//
//  Student.swift
//  StudentList
//
//  Created by Lubelihle Ndlovu on 2025/06/23.
//
import Foundation

struct Student: Identifiable {
    let id = UUID()
    let name: String
    let studentNumber: String
    let speciality: String
    let imageName: String
    let currentYear: String
}
