//
//  ContentView.swift
//  BMIApp23
//
//  Created by USER922-23 on 22/11/2568 BE.
//

import SwiftUI

struct ContentView: View {
    
    @State var kg = ""
    @State  var cm = ""
    @State var result:Double = 0
    @State var resultText = ""
    
    func CalBMI(){
        let w = Double(kg) ?? 0
        let h = Double(cm) ?? 0
        var m:Double = 0
        m = h/100
        
        result = w/(m * m)
        if result < 18.5 {
                resultText = "ผอม"
            } else if result < 23 {
                resultText = "ปกติ"
            } else if result < 25 {
                resultText = "ท้วม"
            } else if result < 30 {
                resultText = "อ้วน"
            } else if result < 40 {
                resultText = "อ้วนมาก"
            } else {
                resultText = "เบาหวานรับทาน"
            }
        
    }
    
    var body: some View {
        ZStack {
            LinearGradient(colors: [.green,.blue], startPoint: .top, endPoint: .bottom)
            
            VStack{
                Text("BMI CACULATOR")
                    .font(.largeTitle)
                    .bold()
                    .foregroundStyle(.white)
                Text("ดัชนีมวลกาย")
                    .foregroundStyle(.white)
                    .font(.title2)
                    .fontWeight(.semibold)
                
                HStack{
                    Text("น้ำหนัก (KG)")
                        .padding()
                        .foregroundStyle(.white)
                    TextField("กรุณากรอกน้ำหนัก",text: $kg)
                        .padding()
                        .background()
                        .cornerRadius(12)
                    
                }
                HStack{
                    Text("ส่วนสูง (CM)")
                        .padding()
                        .foregroundStyle(.white)
                    TextField("กรุณากรอกส่วนสูง",text: $cm)
                        .padding()
                        .background()
                        .cornerRadius(12)
                        
                    
                }
                
                    Button(action:{
                        
                    CalBMI()
                        
                    }
                           ,label:{
                        Text("คำนวณ BMI")
                            .padding()
                            .frame(maxWidth:.infinity)
                            .foregroundStyle(.white)
                            .background(.blue)
                            .cornerRadius(12)
                            
                    })
                
                VStack{
                    Text("ผลลัพธ์")
                        .foregroundStyle(.white)
                    Text("\(result)")
                        .foregroundStyle(.white)
                        .font(.title)
                    Text("\(resultText)")
                        .foregroundStyle(.white)
                        .font(.largeTitle)
                }
                .padding()
                .background(.red)
                .cornerRadius(12)
                
                VStack{
                    Text("เกณฑ์การแปรผล")
                        .font(.title2)
                        .foregroundStyle(.white)
                    HStack{
                    
                        VStack{
                            Text("<18.5")
                            Text("18.5-22.99")
                            Text("23-24.99")
                            Text("25-29.99")
                            Text("30-39.99")
                            Text(">40")
                            
                        }.foregroundStyle(.white)
                        VStack{
                            Text("ผอม")
                            Text("ปกติ")
                            Text("ท้วม")
                            Text("อ้วน")
                            Text("อ้วนมาก")
                            Text("อ้วนมากๆ")
                            
                        }.foregroundStyle(.white)
                        VStack{
                            Text("+")
                            Text("น้อย")
                            Text("+")
                            Text("++")
                            Text("+++")
                            Text("++++")
                            
                        }.foregroundStyle(.white)
                    }
                    
                    
                    
                }
                .padding()
                .frame(width: 350)
                .background(.white.opacity(0.5))
                .cornerRadius(13)
                
            }.padding()
            
            
            
        }
    }
}

#Preview {
    ContentView()
}
