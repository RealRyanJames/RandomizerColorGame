import SwiftUI
import Playgrounds

func rand() -> String {
    
    let color = ["Red", "Green", "Blue"]
    let random_colosr = color.randomElement()!
    return random_colosr
}

struct ContentView: View {
    
    @State var AppName = Render()
    @State var name = ""
    @State var buttonColorName = ""
    
    @State var color = rand()

    var body: some View {
             
             HStack {
                        
                Text("Picked Color By User is: \(self.buttonColorName)")
             }
             
          HStack {      
            
                Spacer()
          
                Button("Red") {
                            
                    if (color == "Red") {

                        self.buttonColorName = "Red is The Correct Color Picked\n"                
                    }
            
                    self.name = self.AppName.RenderUITitle()      
                }
            
                Spacer()
            
                Button("Green") {
                            
                    if (color == "Green") {
                        self.buttonColorName = "Green is The Correct Color Picked\n"
                    }
                    
                    self.name = self.AppName.RenderUITitle()                
                }    
                
                Spacer()
            
                Button("Blue") {
                            
                    if (color == "Blue") {
                        self.buttonColorName = "Blue is The Correct Color Picked\n"
                    }
                      
                    self.name = self.AppName.RenderUITitle()             
                }   
            
                Spacer()
            }
            
        }   
    }

protocol SetupProtool {
    
    func RenderUITitle() -> String
}


struct Render: SetupProtool {
    
    func RenderUITitle() -> String {
        
        let message: String = "Welcome to My App UI"
        return message
    }
    
}


#Preview {
    ContentView()
}
