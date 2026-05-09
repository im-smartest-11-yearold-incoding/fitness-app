import SwiftUI

struct ContentView: View {
    
    @State private var currentDay =
    UserDefaults.standard.integer(forKey: "day") == 0
    ? 1
    : UserDefaults.standard.integer(forKey: "day")
    
    @State private var showWorkout = false
    
    var body: some View {
        
        ZStack {
            
            Color(red: 2/255, green: 15/255, blue: 46/255)
                .ignoresSafeArea()
            
            VStack {
                
                Spacer()
                
                VStack(spacing: 25) {
                    
                    Text("NOVA FITNESS 💪")
                        .font(.system(size: 40, weight: .bold))
                        .foregroundColor(.white)
                    
                    Text("Day \(currentDay) / 365")
                        .font(.system(size: 32, weight: .bold))
                        .foregroundColor(.white)
                    
                    ProgressView(
                        value: Double(currentDay),
                        total: 365
                    )
                    .tint(.white)
                    .frame(width: 250)
                    
                    Button {
                        showWorkout = true
                    } label: {
                        
                        Text("Start Workout")
                            .font(.system(size: 22, weight: .bold))
                            .foregroundColor(.white)
                            .padding()
                            .frame(width: 220)
                            .background(Color.blue)
                            .cornerRadius(15)
                        
                    }
                    
                }
                .padding(40)
                .background(
                    Color(red: 30/255, green: 43/255, blue: 69/255)
                )
                .cornerRadius(25)
                .padding()
                
                Spacer()
            }
        }
        .sheet(isPresented: $showWorkout) {
            
            WorkoutView(day: currentDay) {
                
                currentDay += 1
                
                UserDefaults.standard.set(
                    currentDay,
                    forKey: "day"
                )
                
                showWorkout = false
            }
        }
    }
}

struct Exercise {
    
    let name: String
    let detail: String
    let video: String
    
}

struct WorkoutView: View {
    
    let day: Int
    var onComplete: () -> Void
    
    var exercises: [Exercise] {
        
        if day < 30 {
            
            return [
                
                Exercise(
                    name: "Plank",
                    detail: "20 sec",
                    video: "https://www.youtube.com/watch?v=ASdvN_XEl_c"
                ),
                
                Exercise(
                    name: "Crunches",
                    detail: "12 reps",
                    video: "https://www.youtube.com/watch?v=Xyd_fa5zoEU"
                ),
                
                Exercise(
                    name: "Leg Raises",
                    detail: "10 reps",
                    video: "https://www.youtube.com/watch?v=JB2oyawG9KI"
                )
            ]
        }
        
        else if day < 120 {
            
            return [
                
                Exercise(
                    name: "Bicycle Crunch",
                    detail: "20 reps",
                    video: "https://www.youtube.com/watch?v=9FGilxCbdz8"
                ),
                
                Exercise(
                    name: "Mountain Climbers",
                    detail: "30 sec",
                    video: "https://www.youtube.com/watch?v=nmwgirgXLYM"
                ),
                
                Exercise(
                    name: "Reverse Crunch",
                    detail: "15 reps",
                    video: "https://www.youtube.com/watch?v=XY8KzdDcMFg"
                )
            ]
        }
        
        else {
            
            return [
                
                Exercise(
                    name: "Russian Twists",
                    detail: "30 reps",
                    video: "https://www.youtube.com/watch?v=wkD8rjkodUI"
                ),
                
                Exercise(
                    name: "V-Ups",
                    detail: "15 reps",
                    video: "https://www.youtube.com/watch?v=iP2fjvG0g3w"
                ),
                
                Exercise(
                    name: "Flutter Kicks",
                    detail: "40 sec",
                    video: "https://www.youtube.com/watch?v=K5wuM_gzzro"
                )
            ]
        }
    }
    
    var body: some View {
        
        ZStack {
            
            Color(red: 2/255, green: 15/255, blue: 46/255)
                .ignoresSafeArea()
            
            ScrollView {
                
                VStack(spacing: 25) {
                    
                    Text("Day \(day) Workout")
                        .font(.system(size: 35, weight: .bold))
                        .foregroundColor(.white)
                        .padding(.top)
                    
                    ForEach(exercises, id: \.name) { ex in
                        
                        VStack(spacing: 20) {
                            
                            Text(ex.name)
                                .font(.system(size: 28, weight: .bold))
                                .foregroundColor(.white)
                            
                            Text(ex.detail)
                                .font(.system(size: 20))
                                .foregroundColor(.white)
                            
                            Link(destination: URL(string: ex.video)!) {
                                
                                Text("How To Do It ▶")
                                    .font(.system(size: 18, weight: .bold))
                                    .foregroundColor(.white)
                                    .padding()
                                    .frame(width: 220)
                                    .background(Color.orange)
                                    .cornerRadius(15)
                            }
                            
                        }
                        .padding(30)
                        .frame(maxWidth: .infinity)
                        .background(
                            Color(red: 45/255, green: 59/255, blue: 92/255)
                        )
                        .cornerRadius(20)
                        .padding(.horizontal)
                    }
                    
                    Button {
                        
                        onComplete()
                        
                    } label: {
                        
                        Text("Finish Workout ✅")
                            .font(.system(size: 22, weight: .bold))
                            .foregroundColor(.white)
                            .padding()
                            .frame(width: 260)
                            .background(Color.green)
                            .cornerRadius(15)
                    }
                    .padding(.bottom, 40)
                }
            }
        }
    }
}
