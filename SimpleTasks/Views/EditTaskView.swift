import SwiftUI

struct EditTaskView: View {
    @Bindable var item: Item
    @Environment(\.dismiss) var dismiss
    
    @FocusState private var isTitleFocused: Bool
    @State private var includeTime = false
    @State private var dateSelection: DateSelection = .today
    
    enum DateSelection: String, CaseIterable, Identifiable {
        case today = "Today"
        case tomorrow = "Tomorrow"
        case selectDate = "Select Date"
        var id: String { rawValue }
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                BackgroundView() // Reuse background for consistency
                
                ScrollView {
                    VStack(spacing: 24) {
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Task Title")
                                .font(.caption)
                                .fontWeight(.semibold)
                                .foregroundStyle(.secondary)
                            TextField("Title", text: $item.title)
                                .textFieldStyle(.plain)
                                .focused($isTitleFocused)
                                .padding()
                                .background(.ultraThinMaterial)
                                .cornerRadius(12)
                        }
                        .padding(.horizontal)
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Notes")
                                .font(.caption)
                                .fontWeight(.semibold)
                                .foregroundStyle(.secondary)
                            
                            // Use the new RichTextEditor
                            RichTextEditor(text: $item.notes)
                                .frame(height: 120)
                                .padding(8)
                                .background(.ultraThinMaterial)
                                .cornerRadius(12)
                        }
                        .padding(.horizontal)
                        
                        
                        VStack(alignment: .leading, spacing: 12) {
                             Text("Details")
                                .font(.caption)
                                .fontWeight(.semibold)
                                .foregroundStyle(.secondary)
                            
                            VStack(spacing: 0) {
                                // Date Presets
                                Picker("Date", selection: $dateSelection) {
                                    ForEach(DateSelection.allCases) { selection in
                                        Text(selection.rawValue).tag(selection)
                                    }
                                }
                                .pickerStyle(.segmented)
                                .padding()
                                .onChange(of: dateSelection) { _, newValue in
                                    updateDate(for: newValue)
                                }
                                
                                if dateSelection == .selectDate {
                                    Divider()
                                        .padding(.horizontal)
                                    
                                    DatePicker("Select Date", selection: $item.dueDate, displayedComponents: includeTime ? [.date, .hourAndMinute] : [.date])
                                        .padding()
                                }
                                
                                Divider()
                                    .padding(.horizontal)
                                
                                // Time Toggle
                                Toggle("Include Time", isOn: $includeTime)
                                    .padding()
                                
                                Divider()
                                    .padding(.horizontal)
                                
                                // Priority Dropdown
                                HStack {
                                    Text("Priority")
                                    Spacer()
                                    Picker("Priority", selection: $item.priority) {
                                        ForEach(Priority.allCases) { priority in
                                            Text(priority.rawValue).tag(priority)
                                        }
                                    }
                                    .pickerStyle(.menu)
                                    .labelsHidden() // Hide default label as we made our own "Priority" label
                                }
                                .padding()
                            }
                            .background(.ultraThinMaterial)
                            .cornerRadius(12)
                        }
                        .padding(.horizontal)

                        Spacer(minLength: 40)
                    }
                    .padding(.vertical)
                }
            }
            .navigationTitle("Edit Task")
#if os(iOS)
            .navigationBarTitleDisplayMode(.inline)
#endif
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
            .onAppear {
                isTitleFocused = true
                
                let calendar = Calendar.current
                
                // Determine initial date selection preset
                if calendar.isDateInToday(item.dueDate) {
                    dateSelection = .today
                } else if calendar.isDateInTomorrow(item.dueDate) {
                    dateSelection = .tomorrow
                } else {
                    dateSelection = .selectDate
                }
                
                // Hours toggle is default off as requested. 
                // We only enable it if the existing date already has a non-midnight time.
                let components = calendar.dateComponents([.hour, .minute], from: item.dueDate)
                if let hour = components.hour, let minute = components.minute, (hour != 0 || minute != 0) {
                    includeTime = true
                } else {
                    includeTime = false
                }
            }
        }
    }
    
    private func updateDate(for selection: DateSelection) {
        let calendar = Calendar.current
        var newDate = item.dueDate
        
        switch selection {
        case .today:
            newDate = calendar.startOfDay(for: Date())
        case .tomorrow:
            if let tomorrow = calendar.date(byAdding: .day, value: 1, to: Date()) {
                newDate = calendar.startOfDay(for: tomorrow)
            }
        case .selectDate:
            break // Keep current date
        }
        
        // Ensure we preserve the midnight-only status if time is toggled off
        if !includeTime {
            newDate = calendar.startOfDay(for: newDate)
        }
        
        item.dueDate = newDate
    }
}
