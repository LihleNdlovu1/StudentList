import SwiftUI

struct StudentListView: View {
    var students = sampleStudents

    var body: some View {
        NavigationView {
            List(students) { student in
                NavigationLink(destination: StudentDetailView(student: student)) {
                    HStack {
                        Image(student.imageName)
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(width: 50, height: 50)
                            .clipShape(Circle())
                            .overlay(Circle().stroke(Color.gray, lineWidth: 1))
                            .shadow(radius: 2)

                        VStack(alignment: .leading) {
                            Text(student.name)
                                .font(.headline)
                            Text(student.speciality)
                                .font(.subheadline)
                        }
                    }
                    .padding(.vertical, 5)
                }
            }
            .navigationTitle("Student List")
        }
    }
}

#Preview {
    StudentListView()
}
