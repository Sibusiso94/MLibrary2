import SwiftUI

public struct CircularProgressView: View {
    let progress: Double
    let percentageString: String
    let lineWidth: CGFloat
    let baseLineColour: Color
    let progressColour: Color
    let positiveColor: Color
    
    public init(progress: Double, 
                percentageString: String,
                lineWidth: CGFloat,
                baseLineColour: Color = Color.pink,
                progressColour: Color = Color.pink,
                positiveColor: Color = Color.green) {
        self.progress = progress
        self.percentageString = percentageString
        self.lineWidth = lineWidth
        self.baseLineColour = baseLineColour
        self.progressColour = progressColour
        self.positiveColor = positiveColor
    }
    
    public var body: some View {
        ZStack {
            Circle()
                .stroke(
                    baseLineColour.opacity(0.5),
                    lineWidth: lineWidth
                )
            
            Circle()
                .trim(from: 0, to: progress)
                .stroke(
                    progress > 0.9 ? positiveColor : baseLineColour,
                    style: StrokeStyle(
                        lineWidth: lineWidth,
                        lineCap: .round
                    )
                )
                .rotationEffect(.degrees(-90))
            
            Text(percentageString)
                .font(.title)
                .bold()
                .foregroundStyle(Color.black)
        }
    }
}

#Preview {
    CircularProgressView(progress: 0.8, percentageString: "80%", lineWidth: 30, baseLineColour: Color.pink, progressColour: Color.pink, positiveColor: Color.green)
}
