import SwiftUI
import MicroAppCore

public struct SumMicroApp: MicroApp {
    public var id: String { "sum-addition" }
    public var name: String { "Sum Calculator" }
    public var iconName: String { "plus.circle.fill" }
    
    public init() {}
    
    public var view: AnyView {
        AnyView(SumCalculatorView())
    }
}

struct SumCalculatorView: View {
    @State private var number1: String = ""
    @State private var number2: String = ""
    @State private var result: Double = 0
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Sum Calculator")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            VStack(spacing: 15) {
                TextField("Enter first number", text: $number1)
                    .textFieldStyle(.roundedBorder)
                    .keyboardType(.decimalPad)
                
                TextField("Enter second number", text: $number2)
                    .textFieldStyle(.roundedBorder)
                    .keyboardType(.decimalPad)
                
                Button(action: calculateSum) {
                    Text("Calculate Sum")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
                
                if result != 0 {
                    Text("Result: \(result, specifier: "%.2f")")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .padding()
                        .background(Color.green.opacity(0.2))
                        .cornerRadius(8)
                }
            }
            .padding()
        }
        .padding()
    }
    
    private func calculateSum() {
        let num1 = Double(number1) ?? 0
        let num2 = Double(number2) ?? 0
        result = num1 + num2
    }
}

