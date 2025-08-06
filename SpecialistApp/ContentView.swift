//
//  ContentView.swift
//  SpecialistApp
//
//  Created by Roy Dimapilis on 8/4/25.
//

import SwiftUI

struct Specialist: Identifiable {
    let id = UUID()
    let name: String
    let specialty: String
    let salaryRange: String
    let rating: Double
    let imageName: String
    
}

struct ContentView: View {
    let specialists: [Specialist] = [
        Specialist(name: "Mary Janes", specialty: "Nails", salaryRange: "$100 - $200", rating: 3.5, imageName: "person.fill"),
        Specialist(name: "Jenny Lopez", specialty: "Lashes", salaryRange: "$50 - $100", rating: 4.5, imageName: "person.fill"),
        Specialist(name: "Carla", specialty: "Hair", salaryRange: "$100 - $200", rating: 4.0, imageName: "person.fill"),
        Specialist(name: "Shane", specialty: "Massage", salaryRange: "$100 - $300", rating: 5.0, imageName: "person.fill"),
        Specialist(name: "Shanna", specialty: "Facial", salaryRange: "$100 - $150", rating: 4.0, imageName: "person.fill")

    ]
    
    var body: some View {
        VStack (alignment: .leading){
            
            VStack {
                Text("Find Your Beauty Specialist!")
                    .font(.title)
                    .bold()
                    .multilineTextAlignment(.center)
                    .foregroundStyle(Color.white)
                
                TextField("Type a specialty", text: .constant(""))
                    .padding()
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding()
                
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(Color.indigo)
            
            VStack {
                HStack {
                    Text("Categories")
                        .font(.headline)
                    
                    Spacer() //puts a space in between items on the same row
                    
                    Text("See all")
                        .font(.subheadline)
                        .foregroundStyle(.blue)
                }
                .padding(.horizontal)
                //Horizontal Scrolling View for the Categories
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack {
                        // Category cards with the reusable view
                        CategoryView(icon: "hand.raised", title: "Nails")
                        CategoryView(icon: "eye", title: "Lashes")
                        CategoryView(icon: "wind", title: "Hair")
                        CategoryView(icon: "hands.and.sparkles", title: "Massage")
                        CategoryView(icon: "face.smiling", title: "Facial")
                        
                    }
                }
                .padding(.horizontal)
                
            }
            
            // MARK: Top Specialist
            VStack (alignment: .leading){
                Text("Top Specialist")
                    .font(.headline)
                    .padding(.horizontal)
                    .padding(.vertical, 20)
            }
                // Scroll View for the list of specialist
                ScrollView {
                    VStack(spacing: 16){
                        ForEach(specialists){specialist in
                            SpecialistCard(specialist: specialist)
                    }
                }
            }
            .padding(.horizontal)
           
            
        }
    }
}
// MARK: -Mini-Challenge -> Create the SpecialistCardView using the Speicalist struct
struct SpecialistCard: View {
    let specialist: Specialist
    
    var body: some View {
        HStack() {
            Image(systemName: specialist.imageName)
                .resizable()
                .scaledToFit()
                .frame(width: 40, height: 40)
                .clipShape(Circle())
                .foregroundStyle(Color.indigo)
            
            
            VStack(alignment:.leading) {
                Text(specialist.name)
                    .font(.headline)
                    .foregroundStyle(.indigo)
                
                Text(specialist.specialty)
                    .font(.subheadline)
                
                Text(specialist.salaryRange)
                    .font(.subheadline)
                    .bold()
                
            }
            
            Spacer()
            
            VStack {
                HStack {
                    Image(systemName: "star.fill")
                        .foregroundStyle(.yellow)
                        .font(.caption)
                    Text(String(specialist.rating))
                        .font(.caption)
                }
                
                Button(action: {}){
                    Text("Book")
                        .padding(.vertical, 6)
                        .padding(.horizontal, 12)
                        .foregroundStyle(Color.white)
                        .background(Color.indigo)
                        .cornerRadius(15)
                    
                }
            }
        }
        .padding()
        .cornerRadius(15)
        .background(Color.white)
        .shadow(color: .gray.opacity(0.5), radius: 2)
        
    }
    
}

// Category Card View
struct CategoryView: View {
    let  icon: String
    let title: String
    
    var body: some View {
        VStack {
            
            Image(systemName: icon)
                .resizable()
                .scaledToFit()
                .frame(width: 30, height: 30)
                .padding()
                .background(Color.indigo)
                .clipShape(Circle())
                .foregroundStyle(.white)
            
            Text(title)
                .font(.subheadline)
        }
        .frame(width: 80)
        
    }
    
}

#Preview {
    ContentView()
}
