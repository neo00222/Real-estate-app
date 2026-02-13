import Foundation

struct MockData {

    // MARK: - Properties
    static let properties: [Property] = [
        Property(id: UUID(), title: "Modern Villa with Pool", address: "123 Palm Beach Dr, Palm Beach, FL 33480", price: 1_250_000, bedrooms: 4, bathrooms: 3, squareFeet: 3200, type: .house, description: "Stunning modern villa with infinity pool and ocean views", isActive: true),
        Property(id: UUID(), title: "Downtown Luxury Condo", address: "456 Ocean Ave, Unit 12A, Miami, FL 33139", price: 875_000, bedrooms: 2, bathrooms: 2, squareFeet: 1800, type: .condo, description: "High-rise luxury condo with panoramic city views", isActive: true),
        Property(id: UUID(), title: "Family Townhouse", address: "789 Maple St, Coral Gables, FL 33134", price: 650_000, bedrooms: 3, bathrooms: 2, squareFeet: 2100, type: .townhouse, description: "Spacious townhouse in family-friendly neighborhood", isActive: true),
        Property(id: UUID(), title: "Beachfront Apartment", address: "321 Surf Blvd, Apt 5B, Fort Lauderdale, FL 33301", price: 525_000, bedrooms: 2, bathrooms: 1, squareFeet: 1200, type: .apartment, description: "Steps from the beach with stunning sunrise views", isActive: true),
        Property(id: UUID(), title: "Commercial Office Space", address: "555 Business Park Dr, Boca Raton, FL 33431", price: 2_100_000, bedrooms: 0, bathrooms: 4, squareFeet: 5500, type: .commercial, description: "Prime commercial space in business district", isActive: true),
        Property(id: UUID(), title: "Suburban Family Home", address: "888 Oak Lane, Wellington, FL 33414", price: 485_000, bedrooms: 4, bathrooms: 3, squareFeet: 2800, type: .house, description: "Beautiful family home with large backyard", isActive: true)
    ]

    // MARK: - Leads
    static let leads: [Lead] = [
        Lead(
            id: UUID(),
            name: "Sarah Johnson",
            phone: "+1 (555) 123-4567",
            email: "sarah.j@email.com",
            score: 92,
            propertyInterest: "Modern Villa with Pool - Palm Beach",
            notes: "Pre-approved for $900K. Very motivated buyer, looking to close within 2 months.",
            lastContactDate: Date.minutesAgo(35),
            source: .whatsapp,
            aiSummary: "Sarah Johnson is a highly qualified buyer with mortgage pre-approval up to $900K. She has shown strong interest in the Palm Beach villa property, has visited twice, and has asked detailed questions about closing timelines. She is decisive, communicates promptly, and is looking to relocate from New York within 2 months. Recommendation: High priority - schedule a follow-up showing and discuss offer strategy.",
            conversations: MockData.sarahConversations
        ),
        Lead(
            id: UUID(),
            name: "Michael Chen",
            phone: "+1 (555) 234-5678",
            email: "m.chen@email.com",
            score: 85,
            propertyInterest: "Downtown Luxury Condo - Miami",
            notes: "Investment buyer. Looking at multiple properties.",
            lastContactDate: Date.hoursAgo(2),
            source: .phone,
            aiSummary: "Michael Chen is an experienced real estate investor looking to expand his portfolio in the Miami area. He has a strong financial background and is interested in properties with good rental yield potential. He is comparing multiple options and prefers data-driven discussions. Recommendation: Prepare rental income projections and ROI analysis for the downtown condo.",
            conversations: MockData.genericConversations
        ),
        Lead(
            id: UUID(),
            name: "Emily Rodriguez",
            phone: "+1 (555) 345-6789",
            email: "emily.r@email.com",
            score: 78,
            propertyInterest: "Family Townhouse - Coral Gables",
            notes: "Growing family, needs school district info.",
            lastContactDate: Date.hoursAgo(5),
            source: .messages,
            aiSummary: "Emily Rodriguez is a young mother looking for a family-friendly home near top-rated schools. She values community and safety. She has shown consistent interest but wants to involve her husband in the final decision. Recommendation: Prepare school district comparison and schedule a weekend viewing for both partners.",
            conversations: MockData.genericConversations
        ),
        Lead(
            id: UUID(),
            name: "David Park",
            phone: "+1 (555) 456-7890",
            email: "d.park@email.com",
            score: 71,
            propertyInterest: "Beachfront Apartment - Fort Lauderdale",
            notes: "Relocating from Chicago. Remote worker.",
            lastContactDate: Date.daysAgo(1),
            source: .whatsapp,
            aiSummary: "David Park works remotely in tech and is relocating to South Florida for lifestyle reasons. He prioritizes fast internet, proximity to the beach, and a modern workspace area. Budget is flexible. Recommendation: Highlight the apartment's fiber internet availability and home office potential.",
            conversations: MockData.genericConversations
        ),
        Lead(
            id: UUID(),
            name: "Amanda Foster",
            phone: "+1 (555) 567-8901",
            email: "a.foster@email.com",
            score: 65,
            propertyInterest: "Suburban Family Home - Wellington",
            notes: "First-time buyer. Needs guidance on process.",
            lastContactDate: Date.daysAgo(1),
            source: .crm,
            aiSummary: "Amanda Foster is a first-time homebuyer who needs significant guidance through the purchasing process. She is enthusiastic but unfamiliar with mortgage options and closing procedures. Recommendation: Schedule a buyer consultation to walk through the entire process and connect her with a mortgage broker.",
            conversations: MockData.genericConversations
        ),
        Lead(
            id: UUID(),
            name: "James Wilson",
            phone: "+1 (555) 678-9012",
            email: "j.wilson@email.com",
            score: 58,
            propertyInterest: "Commercial Office Space - Boca Raton",
            notes: "Expanding his law firm. Needs parking.",
            lastContactDate: Date.daysAgo(2),
            source: .phone,
            aiSummary: "James Wilson is a senior partner at a growing law firm looking to expand office space. Key requirements include ample parking, professional atmosphere, and room for 20+ employees. He is methodical in decision-making and will likely involve partners. Recommendation: Prepare a detailed floor plan and parking analysis.",
            conversations: MockData.genericConversations
        ),
        Lead(
            id: UUID(),
            name: "Lisa Martinez",
            phone: "+1 (555) 789-0123",
            email: "l.martinez@email.com",
            score: 45,
            propertyInterest: "Downtown Luxury Condo - Miami",
            notes: "Browsing stage. Not ready to commit yet.",
            lastContactDate: Date.daysAgo(3),
            source: .website,
            aiSummary: "Lisa Martinez is in the early exploration phase. She has attended two open houses but hasn't shown urgency. She frequently asks about market trends rather than specific properties. Recommendation: Add to nurture campaign with monthly market updates and new listing alerts.",
            conversations: MockData.genericConversations
        ),
        Lead(
            id: UUID(),
            name: "Robert Kim",
            phone: "+1 (555) 890-1234",
            email: "r.kim@email.com",
            score: 42,
            propertyInterest: "Modern Villa with Pool - Palm Beach",
            notes: "High budget but very indecisive.",
            lastContactDate: Date.daysAgo(4),
            source: .whatsapp,
            aiSummary: "Robert Kim has significant purchasing power but has been looking for over 6 months without making a decision. He tends to second-guess choices and has backed out of two previous offers elsewhere. Recommendation: Focus on scarcity and urgency, present limited-time opportunities.",
            conversations: MockData.genericConversations
        ),
        Lead(
            id: UUID(),
            name: "Nicole Thompson",
            phone: "+1 (555) 901-2345",
            email: "n.thompson@email.com",
            score: 35,
            propertyInterest: "Family Townhouse - Coral Gables",
            notes: "Budget constraints. Exploring financing options.",
            lastContactDate: Date.daysAgo(5),
            source: .messages,
            aiSummary: "Nicole Thompson is interested but faces budget constraints. She needs to explore various financing options and may need to adjust her property expectations. Recommendation: Connect with FHA-friendly mortgage broker and suggest properties in a lower price range.",
            conversations: MockData.genericConversations
        ),
        Lead(
            id: UUID(),
            name: "Carlos Reyes",
            phone: "+1 (555) 012-3456",
            email: "c.reyes@email.com",
            score: 28,
            propertyInterest: "Beachfront Apartment - Fort Lauderdale",
            notes: "International buyer. Visa complications.",
            lastContactDate: Date.daysAgo(7),
            source: .crm,
            aiSummary: "Carlos Reyes is an international buyer from Colombia with visa and foreign buyer financing complications. The process may take significantly longer than typical transactions. Recommendation: Low priority for now. Connect with international real estate attorney and revisit in 3 months.",
            conversations: MockData.genericConversations
        ),
        Lead(
            id: UUID(),
            name: "Patricia Hughes",
            phone: "+1 (555) 111-2222",
            email: "p.hughes@email.com",
            score: 88,
            propertyInterest: "Suburban Family Home - Wellington",
            notes: "Downsizing from large estate. Cash buyer.",
            lastContactDate: Date.minutesAgo(90),
            source: .phone,
            aiSummary: "Patricia Hughes is a cash buyer downsizing from a large estate. She is motivated, decisive, and has clear requirements. She values quality over quantity and wants a move-in ready home. Recommendation: High priority - present curated selection of turnkey properties.",
            conversations: MockData.genericConversations
        ),
        Lead(
            id: UUID(),
            name: "Thomas Wright",
            phone: "+1 (555) 333-4444",
            email: "t.wright@email.com",
            score: 15,
            propertyInterest: "Commercial Office Space - Boca Raton",
            notes: "Just inquired online. No response to follow-up.",
            lastContactDate: Date.daysAgo(10),
            source: .website,
            aiSummary: "Thomas Wright submitted an online inquiry but has not responded to any follow-up attempts via email or phone. Engagement level is very low. Recommendation: Place in automated drip campaign and revisit if engagement improves.",
            conversations: []
        )
    ]

    // MARK: - Conversations
    static let sarahConversations: [ChatMessage] = [
        ChatMessage(id: UUID(), content: "Hi! I saw the listing for the Palm Beach villa. Is it still available?", timestamp: Date.hoursAgo(48), isFromUser: false, messageType: .text),
        ChatMessage(id: UUID(), content: "Hi Sarah! Yes, the Modern Villa with Pool is still on the market. It's a stunning property at $1.25M. Would you like to schedule a viewing?", timestamp: Date.hoursAgo(47), isFromUser: true, messageType: .text),
        ChatMessage(id: UUID(), content: "That sounds great! I'm pre-approved for up to $900K. Is there any room for negotiation on the price?", timestamp: Date.hoursAgo(46), isFromUser: false, messageType: .text),
        ChatMessage(id: UUID(), content: "The sellers are motivated, so there may be some flexibility. Let's discuss this during the viewing. When works best for you?", timestamp: Date.hoursAgo(45), isFromUser: true, messageType: .text),
        ChatMessage(id: UUID(), content: "How about this Saturday at 10 AM?", timestamp: Date.hoursAgo(44), isFromUser: false, messageType: .text),
        ChatMessage(id: UUID(), content: "Perfect! I've scheduled the viewing for Saturday at 10 AM. I'll send you the full property details and comparable sales in the area beforehand.", timestamp: Date.hoursAgo(43), isFromUser: true, messageType: .text),
        ChatMessage(id: UUID(), content: "Amazing, thank you! I'm really excited about this one.", timestamp: Date.minutesAgo(35), isFromUser: false, messageType: .text)
    ]

    static let genericConversations: [ChatMessage] = [
        ChatMessage(id: UUID(), content: "Hello, I'm interested in learning more about properties in the area.", timestamp: Date.daysAgo(3), isFromUser: false, messageType: .text),
        ChatMessage(id: UUID(), content: "Welcome! I'd love to help you find the perfect property. What are you looking for in terms of size and location?", timestamp: Date.daysAgo(3), isFromUser: true, messageType: .text),
        ChatMessage(id: UUID(), content: "I'm looking for something modern, ideally 2-3 bedrooms.", timestamp: Date.daysAgo(2), isFromUser: false, messageType: .text),
        ChatMessage(id: UUID(), content: "Great taste! I have several options that might interest you. Let me put together a curated list based on your preferences.", timestamp: Date.daysAgo(2), isFromUser: true, messageType: .text)
    ]

    // MARK: - Tasks
    static let tasks: [TaskItem] = [
        TaskItem(id: UUID(), title: "Follow up with Sarah Johnson", taskDescription: "Call to discuss offer strategy for Palm Beach villa", isCompleted: false, dueDate: Date(), priority: .high),
        TaskItem(id: UUID(), title: "Prepare CMA for Michael Chen", taskDescription: "Comparative market analysis for Miami downtown condos", isCompleted: false, dueDate: Date(), priority: .high),
        TaskItem(id: UUID(), title: "Send school district info to Emily", taskDescription: "Compile school ratings and send via WhatsApp", isCompleted: false, dueDate: Date(), priority: .medium),
        TaskItem(id: UUID(), title: "Update property listings", taskDescription: "Add new photos for Wellington home", isCompleted: true, dueDate: Date(), priority: .medium),
        TaskItem(id: UUID(), title: "Schedule open house", taskDescription: "Set up open house for Coral Gables townhouse this weekend", isCompleted: false, dueDate: Date.daysFromNow(1), priority: .medium),
        TaskItem(id: UUID(), title: "Review Patricia's offer", taskDescription: "Review and respond to cash offer on Wellington property", isCompleted: false, dueDate: Date(), priority: .high),
        TaskItem(id: UUID(), title: "Connect Amanda with broker", taskDescription: "Introduction to mortgage broker for first-time buyer guidance", isCompleted: false, dueDate: Date.daysFromNow(1), priority: .low),
        TaskItem(id: UUID(), title: "Market update newsletter", taskDescription: "Prepare weekly market update for email list", isCompleted: true, dueDate: Date.daysAgo(1), priority: .low)
    ]

    // MARK: - Calendar Events
    static let events: [CalendarEvent] = [
        CalendarEvent(id: UUID(), title: "Villa Viewing - Sarah Johnson", date: Date.hoursFromNow(2), endDate: Date.hoursFromNow(3), location: "123 Palm Beach Dr", notes: "Bring comparable sales data", eventType: .viewing, leadName: "Sarah Johnson"),
        CalendarEvent(id: UUID(), title: "Team Meeting", date: Date.hoursFromNow(5), endDate: Date.hoursFromNow(6), location: "Office", notes: "Weekly pipeline review", eventType: .meeting, leadName: nil),
        CalendarEvent(id: UUID(), title: "Open House - Coral Gables", date: Date.daysFromNow(2), endDate: nil, location: "789 Maple St", notes: "Prepare staging and refreshments", eventType: .openHouse, leadName: nil),
        CalendarEvent(id: UUID(), title: "Follow Up - David Park", date: Date.daysFromNow(1), endDate: nil, location: nil, notes: "Send virtual tour link", eventType: .followUp, leadName: "David Park"),
        CalendarEvent(id: UUID(), title: "Closing - Wellington Home", date: Date.daysFromNow(5), endDate: nil, location: "Title Company Office", notes: "All documents prepared", eventType: .closing, leadName: "Patricia Hughes"),
        CalendarEvent(id: UUID(), title: "Condo Showing - Michael Chen", date: Date.daysFromNow(3), endDate: nil, location: "456 Ocean Ave", notes: "Prepare ROI analysis", eventType: .viewing, leadName: "Michael Chen")
    ]

    // MARK: - AI Assistant Messages
    static let aiWelcomeMessages: [ChatMessage] = [
        ChatMessage(id: UUID(), content: "Hello! I'm your AI assistant. I can help you with lead insights, scheduling, and strategy tips. What would you like to know?", timestamp: Date(), isFromUser: false, messageType: .text)
    ]

    // MARK: - Onboarding Practice Messages
    static let onboardingPracticeMessages: [ChatMessage] = [
        ChatMessage(id: UUID(), content: "Hi there! I'm looking for a 3-bedroom house in a quiet neighborhood. My budget is around $500,000. Can you help me?", timestamp: Date(), isFromUser: false, messageType: .text)
    ]
}
