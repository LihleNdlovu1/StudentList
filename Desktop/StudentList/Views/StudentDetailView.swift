import SwiftUI

struct StudentDetailView: View {
    let student: Student

    var body: some View {
        VStack(spacing: 20) {
            Image(student.imageName)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 150, height: 150)
                .clipShape(Circle())
                .overlay(Circle().stroke(Color.gray, lineWidth: 1))
                .shadow(radius: 5)

            Text(student.name)
                .font(.title)
                .bold()

            VStack(alignment: .leading, spacing: 10) {
                reusableSection(sectionHeading: "🎓 Student Number:", sectionInformation: student.studentNumber)
                reusableSection(sectionHeading: "📘 Speciality:", sectionInformation: student.speciality)
                reusableSection(sectionHeading: "📅 Current Year:", sectionInformation: student.currentYear)
            
            }
            
            .font(.body)
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(10)

            Spacer()
        }
        .padding()
        .navigationTitle("Student Profile")
    }
    @ViewBuilder func reusableSection(sectionHeading: String, sectionInformation: String) -> some View{
        HStack {
            Text(sectionHeading)
                .bold()
            Spacer()
            Text(sectionInformation)
        }
        
        NavigationLink(destination: Settings()) { // Destination is your SettingsView
                          Text("Go to Settings")
                              .font(.headline)
                              .padding()
                              .background(Color.green)
                              .foregroundColor(.white)
                              .cornerRadius(10)
                      }
                      .padding(.bottom, 50)
    }
}

#Preview {
    StudentDetailView(student: sampleStudents[0])
}
