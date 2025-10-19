//
//  ContentView.swift
//  calculatorLession
//
//  Created by Moch Raditya Revanto on 19/10/25.
//

import SwiftUI

enum CalcButton: String{
    case one = "1"
    case two = "2"
    case three = "3"
    case four = "4"
    case five = "5"
    case six = "6"
    case seven = "7"
    case eight = "8"
    case nine = "9"
    case zero = "0"
    case add = "+"
    case subtract = "-"
    case divide = "/"
    case mutlipy = "x"
    case equal = "="
    case clear = "AC"
    case decimal = "."
    case percent = "%"
    case negative = "-/+"
    
    var ButtonColor: Color{
        switch self{
        case .add, .subtract, .mutlipy, .divide, .equal:
            return .orange
        case .clear, .negative, .percent:
            return Color(.lightGray)
        default:
            return Color(UIColor(red: 55/255.0, green: 55/255.0, blue: 55/255.0, alpha: 1))
        }
    }
}

enum Operation {
    case add, subtract, divide, mutlipy, none
}
 
struct ContentView: View {
    
    @State var value = "0"
    @State var runningNumber = 0
    @State var currentOperation: Operation = .none
    
    let buttons: [[CalcButton]] = [
        [.clear, .negative, .percent, .divide  ],
        [.seven, .eight, .nine, .mutlipy],
        [.four, .five, .six, .subtract],
        [.one, .two, .three, .add],
        [.zero, .decimal, .equal]
    ]
    
    var body: some View {
        ZStack{
            Color.black.edgesIgnoringSafeArea(.all)
            
            VStack{
                Spacer()
                HStack{
                    Spacer()
                    Text(value)
                        .bold()
                        .font(
                            .system(size: 100))
                        .foregroundColor(.white)
                    
                }.padding()
                
                ForEach(buttons, id:\.self){
                    row in
                    HStack(spacing: 12) {
                        ForEach(row, id:\.self){
                            item in
                            Button(action: {
                                self.didTap(button: item)
                            }, label: {
                                Text(item.rawValue)
                                    .font(.system(size: 32))
                                    .frame(width: self.ButtonWidth(item: item), height: self.ButtonHeight() )
                                    .background(item.ButtonColor)
                                    .foregroundColor(.white)
                                    .cornerRadius(self.ButtonWidth(item: item)/2)
                            })

                        }
                    }
                    
                }.padding(.bottom, 3)
                
            }
        }
    }
    
    func didTap(button: CalcButton){
        switch button{
        case .add, .subtract, .mutlipy, .divide, .equal:
            if button == .add {
                self.currentOperation = .add
                self.runningNumber = Int(self.value) ?? 0
            }
            else if button == .subtract {
                self.currentOperation = .subtract
                self.runningNumber = Int(self.value) ?? 0
            }
            else if button == .mutlipy {
                self.currentOperation = .mutlipy
                self.runningNumber = Int(self.value) ?? 0
            }
            else if button == .divide {
                self.currentOperation = .divide
                self.runningNumber = Int(self.value) ?? 0
            }
            else if button == .equal {
                
                let runningValue = self.runningNumber
                let currentValue = Int(self.value) ?? 0
                switch self.currentOperation {
                case .add:
                    self.value="\(runningValue + currentValue)"
                case .subtract:
                    self.value="\(runningValue - currentValue)"
                case .divide:
                    let result = Double(runningValue) / Double(currentValue)
                    self.value = String(format: "%.2f", result)
                case .mutlipy:
                    self.value="\(runningValue * currentValue)"
                case .none:
                    break
                }
            }
            if button != .equal{
                self.value = "0"
            }
        case .clear:
            self.value = "0"
        case .decimal, .negative, .percent:
            break
        default:
            let number = button.rawValue
            if self.value == "0"{
                value = number
            }
            else{
                self.value = "\(self.value)\(number)"
            }
        }
    }
    
    func ButtonWidth(item: CalcButton) -> CGFloat{
        if item == .zero{
            return ((UIScreen.main.bounds.width - (4*12)) / 4) * 2
        }
        return (UIScreen.main.bounds.width - (5*12)) / 4
    }
    
    func ButtonHeight() -> CGFloat{
        return (UIScreen.main.bounds.width - (5*12)) / 4
    }
}

#Preview {
    ContentView()
}
