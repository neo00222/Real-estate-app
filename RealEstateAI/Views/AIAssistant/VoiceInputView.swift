import SwiftUI

struct VoiceInputView: View {
    @Binding var isRecording: Bool
    @State private var pulseAnimation = false

    var body: some View {
        VStack(spacing: 24) {
            Spacer()

            // Recording indicator
            ZStack {
                // Pulse rings
                if isRecording {
                    Circle()
                        .stroke(Color.accentTeal.opacity(0.3), lineWidth: 2)
                        .frame(width: 140, height: 140)
                        .scaleEffect(pulseAnimation ? 1.3 : 1.0)
                        .opacity(pulseAnimation ? 0.0 : 0.5)

                    Circle()
                        .stroke(Color.accentTeal.opacity(0.3), lineWidth: 2)
                        .frame(width: 140, height: 140)
                        .scaleEffect(pulseAnimation ? 1.15 : 1.0)
                        .opacity(pulseAnimation ? 0.0 : 0.3)
                }

                // Main circle
                Circle()
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [
                                isRecording ? .scoreRed : .accentTeal,
                                isRecording ? .scoreRed.opacity(0.7) : .accentTeal.opacity(0.7)
                            ]),
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 100, height: 100)

                Image(systemName: isRecording ? "waveform" : "mic.fill")
                    .font(.system(size: 36))
                    .foregroundColor(.white)
            }

            Text(isRecording ? "Listening..." : "Tap to speak")
                .font(.headline)
                .foregroundColor(isRecording ? .scoreRed : .secondary)

            if isRecording {
                Text("Ask anything about your leads or pipeline")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Spacer()

            // Cancel button
            Button(action: { isRecording = false }) {
                Text("Cancel")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 10)
                    .background(Color(.systemGray6))
                    .cornerRadius(20)
            }
            .padding(.bottom, 40)
        }
        .onAppear {
            withAnimation(.easeInOut(duration: 1.0).repeatForever(autoreverses: false)) {
                pulseAnimation = true
            }
        }
    }
}
