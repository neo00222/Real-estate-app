import SwiftUI

struct LeadProfileView: View {
    let lead: Lead
    @EnvironmentObject var leadsViewModel: LeadsViewModel
    @State private var notes: String
    @State private var showAISummary = false
    @State private var showConversation = false

    init(lead: Lead) {
        self.lead = lead
        _notes = State(initialValue: lead.notes)
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // Header card
                headerCard

                // Quick actions
                quickActions

                // Contact info
                contactInfoCard

                // Property interest
                propertyInterestCard

                // AI Summary
                aiSummaryCard

                // Notes
                notesCard
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle(lead.name)
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $showConversation) {
            ConversationView(lead: lead)
        }
    }

    // MARK: - Header Card
    private var headerCard: some View {
        VStack(spacing: 16) {
            // Avatar
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [
                                Color.scoreColor(for: lead.score),
                                Color.scoreColor(for: lead.score).opacity(0.6)
                            ]),
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 80, height: 80)

                Text(lead.avatarInitials)
                    .font(.system(size: 28, weight: .bold))
                    .foregroundColor(.white)
            }

            VStack(spacing: 4) {
                Text(lead.name)
                    .font(.title2)
                    .fontWeight(.bold)

                HStack(spacing: 6) {
                    Image(systemName: lead.source.iconName)
                        .font(.system(size: 12))
                    Text("via \(lead.source.rawValue)")
                        .font(.caption)
                }
                .foregroundColor(.secondary)

                Text("Last contact: \(lead.timeAgoString)")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            // Score
            VStack(spacing: 8) {
                ScoreBadge(score: lead.score, size: .large)

                Text("Lead Score")
                    .font(.caption)
                    .foregroundColor(.secondary)

                ScoreBar(score: lead.score)
                    .frame(maxWidth: 200)

                Text(lead.scoreCategory.rawValue + " Lead")
                    .font(.caption)
                    .fontWeight(.semibold)
                    .foregroundColor(Color.scoreColor(for: lead.score))
                    .padding(.horizontal, 12)
                    .padding(.vertical, 4)
                    .background(Color.scoreColor(for: lead.score).opacity(0.1))
                    .cornerRadius(12)
            }
        }
        .frame(maxWidth: .infinity)
        .cardStyle()
    }

    // MARK: - Quick Actions
    private var quickActions: some View {
        HStack(spacing: 12) {
            QuickActionButton(icon: "message.fill", title: "Conversation", color: .accentTeal) {
                showConversation = true
            }

            QuickActionButton(icon: "phone.fill", title: "Call", color: .scoreGreen) {}

            QuickActionButton(icon: "envelope.fill", title: "Email", color: .primaryBlue) {}
        }
    }

    // MARK: - Contact Info
    private var contactInfoCard: some View {
        VStack(spacing: 12) {
            HStack {
                Text("Contact Information")
                    .font(.headline)
                Spacer()
            }

            InfoRow(icon: "phone.fill", title: "Phone", value: lead.phone)
            Divider()
            InfoRow(icon: "envelope.fill", title: "Email", value: lead.email)
        }
        .cardStyle()
    }

    // MARK: - Property Interest
    private var propertyInterestCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Property Interest")
                    .font(.headline)
                Spacer()
                Image(systemName: "house.fill")
                    .foregroundColor(.accentTeal)
            }

            HStack(spacing: 12) {
                ZStack {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color.accentTeal.opacity(0.1))
                        .frame(width: 56, height: 56)

                    Image(systemName: "house.fill")
                        .font(.system(size: 24))
                        .foregroundColor(.accentTeal)
                }

                VStack(alignment: .leading, spacing: 2) {
                    Text(lead.propertyInterest)
                        .font(.subheadline)
                        .fontWeight(.medium)

                    Text("Active interest")
                        .font(.caption)
                        .foregroundColor(.accentTeal)
                }
            }
        }
        .cardStyle()
    }

    // MARK: - AI Summary
    private var aiSummaryCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            Button(action: {
                withAnimation(.spring(response: 0.3)) {
                    showAISummary.toggle()
                }
            }) {
                HStack {
                    Image(systemName: "sparkles")
                        .foregroundColor(.accentTeal)

                    Text("AI Summary")
                        .font(.headline)
                        .foregroundColor(.primary)

                    Spacer()

                    Image(systemName: showAISummary ? "chevron.up" : "chevron.down")
                        .foregroundColor(.secondary)
                        .font(.system(size: 14))
                }
            }

            if showAISummary {
                Text(lead.aiSummary)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
                    .transition(.opacity.combined(with: .move(edge: .top)))
            }
        }
        .cardStyle()
    }

    // MARK: - Notes
    private var notesCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: "note.text")
                    .foregroundColor(.accentTeal)
                Text("Notes")
                    .font(.headline)
            }

            TextEditor(text: $notes)
                .font(.subheadline)
                .frame(minHeight: 100)
                .padding(8)
                .background(Color(.systemGray6))
                .cornerRadius(8)
                .onChange(of: notes) { _, newValue in
                    leadsViewModel.updateNotes(for: lead.id, notes: newValue)
                }
        }
        .cardStyle()
    }
}

struct QuickActionButton: View {
    let icon: String
    let title: String
    let color: Color
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                ZStack {
                    Circle()
                        .fill(color.opacity(0.15))
                        .frame(width: 48, height: 48)

                    Image(systemName: icon)
                        .font(.system(size: 18))
                        .foregroundColor(color)
                }

                Text(title)
                    .font(.caption2)
                    .foregroundColor(.secondary)
            }
            .frame(maxWidth: .infinity)
        }
    }
}

// MARK: - Conversation View
struct ConversationView: View {
    let lead: Lead
    @Environment(\.dismiss) var dismiss
    @State private var messageText = ""
    @State private var isAIMode = true

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // AI/Manual toggle
                HStack {
                    Spacer()
                    Picker("Mode", selection: $isAIMode) {
                        Text("AI Handling").tag(true)
                        Text("Manual").tag(false)
                    }
                    .pickerStyle(.segmented)
                    .frame(width: 220)
                    Spacer()
                }
                .padding(.vertical, 8)

                if isAIMode {
                    HStack(spacing: 6) {
                        Image(systemName: "sparkles")
                            .font(.caption)
                        Text("AI is handling this conversation")
                            .font(.caption)
                    }
                    .foregroundColor(.accentTeal)
                    .padding(.vertical, 4)
                }

                // Messages
                ScrollView {
                    LazyVStack(spacing: 10) {
                        ForEach(lead.conversations) { message in
                            ConversationBubble(message: message)
                        }
                    }
                    .padding()
                }

                // Input area
                if !isAIMode {
                    HStack(spacing: 12) {
                        TextField("Type a message...", text: $messageText)
                            .padding(.horizontal, 14)
                            .padding(.vertical, 10)
                            .background(Color(.systemGray6))
                            .cornerRadius(20)

                        Button(action: {}) {
                            Image(systemName: "arrow.up.circle.fill")
                                .font(.system(size: 32))
                                .foregroundColor(.accentTeal)
                        }
                        .disabled(messageText.isEmpty)
                    }
                    .padding(.horizontal)
                    .padding(.vertical, 10)
                }
            }
            .navigationTitle(lead.name)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { dismiss() }
                        .foregroundColor(.accentTeal)
                }
            }
        }
    }
}

struct ConversationBubble: View {
    let message: ChatMessage

    var body: some View {
        HStack {
            if message.isFromUser { Spacer(minLength: 60) }

            VStack(alignment: message.isFromUser ? .trailing : .leading, spacing: 4) {
                if !message.isFromUser {
                    Text("Lead")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }

                Text(message.content)
                    .font(.body)
                    .foregroundColor(message.isFromUser ? .white : .primary)
                    .padding(.horizontal, 14)
                    .padding(.vertical, 10)
                    .background(
                        message.isFromUser ?
                            Color.accentTeal :
                            Color(.systemGray5)
                    )
                    .cornerRadius(18)

                Text(message.timeString)
                    .font(.caption2)
                    .foregroundColor(.secondary)
            }

            if !message.isFromUser { Spacer(minLength: 60) }
        }
    }
}
