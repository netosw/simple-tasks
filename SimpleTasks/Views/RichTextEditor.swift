import SwiftUI
import Combine

#if os(iOS)
import UIKit

// Context object to bridge SwiftUI buttons with UIKit Text View
class RichTextContext: ObservableObject {
    weak var textView: UITextView?
    
    func insertText(_ text: String) {
        guard let textView = textView else { return }
        let range = textView.selectedRange
        let currentText = textView.text as NSString
        let newText = currentText.replacingCharacters(in: range, with: text)
        textView.text = newText
        // Trigger delegate update manually since we modified text directly
        textView.delegate?.textViewDidChange?(textView)
        
        // Move cursor
        textView.selectedRange = NSRange(location: range.location + text.count, length: 0)
    }
    
    func insertWrapper(_ wrapper: String) {
        guard let textView = textView else { return }
        let range = textView.selectedRange
        let currentText = textView.text as NSString
        
        if range.length > 0 {
            // Wrap existing selection
            let selectedText = currentText.substring(with: range)
            let newSubstring = "\(wrapper)\(selectedText)\(wrapper)"
            let newText = currentText.replacingCharacters(in: range, with: newSubstring)
            textView.text = newText
            // Trigger delegate
            textView.delegate?.textViewDidChange?(textView)
            
            // Move cursor to end
            textView.selectedRange = NSRange(location: range.location + newSubstring.count, length: 0)
        } else {
            // Insert wrapper empty
            let newSubstring = "\(wrapper)\(wrapper)"
            let newText = currentText.replacingCharacters(in: range, with: newSubstring)
            textView.text = newText
            // Trigger delegate
            textView.delegate?.textViewDidChange?(textView)
            
            // Move cursor to middle
            textView.selectedRange = NSRange(location: range.location + wrapper.count, length: 0)
        }
    }
}

struct RichTextEditor: View {
    @Binding var text: String
    @StateObject private var context = RichTextContext()
    
    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            UITextViewWrapper(text: $text, context: context)
            
            // Floating Toolbar
            HStack(spacing: 12) {
                Button(action: { context.insertText("• ") }) {
                    Image(systemName: "list.bullet")
                        .font(.system(size: 14, weight: .semibold))
                }
                
                Divider()
                    .frame(height: 16)
                
                Button(action: { context.insertWrapper("**") }) {
                    Image(systemName: "bold")
                        .font(.system(size: 14, weight: .semibold))
                }
                
                Button(action: { context.insertWrapper("*") }) {
                    Image(systemName: "italic")
                        .font(.system(size: 14, weight: .semibold))
                }
            }
            .padding(10)
            .background(.ultraThinMaterial)
            .clipShape(Capsule())
            .padding(12)
            .shadow(color: .black.opacity(0.1), radius: 4, x: 0, y: 2)
        }
    }
}

private struct UITextViewWrapper: UIViewRepresentable {
    @Binding var text: String
    var context: RichTextContext
    
    func makeUIView(context: Context) -> UITextView {
        let textView = UITextView()
        self.context.textView = textView // Capture ref
        textView.delegate = context.coordinator
        textView.backgroundColor = UIColor.clear
        textView.font = UIFont.preferredFont(forTextStyle: .body)
        textView.textColor = UIColor.label
        textView.isScrollEnabled = true
        textView.showsVerticalScrollIndicator = true
        
        // Add some bottom padding so text doesn't go under the floating toolbar
        textView.textContainerInset = UIEdgeInsets(top: 8, left: 4, bottom: 50, right: 4)
        
        return textView
    }
    
    func updateUIView(_ uiView: UITextView, context: Context) {
        if uiView.text != text {
            uiView.text = text
        }
        // Ensure context always has the latest ref if view regenerates (unlikely but safe)
        if self.context.textView !== uiView {
            self.context.textView = uiView
        }
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    class Coordinator: NSObject, UITextViewDelegate {
        var parent: UITextViewWrapper
        
        init(_ parent: UITextViewWrapper) {
            self.parent = parent
        }
        
        func textViewDidChange(_ textView: UITextView) {
            parent.text = textView.text
        }
        
        func textView(_ textView: UITextView, shouldChangeTextIn range: NSRange, replacementText text: String) -> Bool {
            if text == "\n" {
                // Get the current line
                let nsText = textView.text as NSString
                let selectedRange = textView.selectedRange
                let lineRange = nsText.lineRange(for: NSRange(location: selectedRange.location, length: 0))
                let currentLine = nsText.substring(with: lineRange)
                
                // Check if current line starts with a bullet
                if currentLine.trimmingCharacters(in: .whitespaces).hasPrefix("• ") {
                    // If the current line is JUST a bullet, delete it (stop bulleting)
                    if currentLine.trimmingCharacters(in: .whitespaces) == "• " {
                        let newText = nsText.replacingCharacters(in: lineRange, with: "")
                        textView.text = newText
                        parent.text = newText
                        return false
                    }
                    
                    // Otherwise, continue the bullet on the next line
                    let bullet = "• "
                    let newText = nsText.replacingCharacters(in: selectedRange, with: "\n" + bullet)
                    textView.text = newText
                    parent.text = newText
                    
                    // Move cursor
                    textView.selectedRange = NSRange(location: selectedRange.location + 1 + bullet.count, length: 0)
                    return false
                }
            }
            return true
        }
    }
}

#else
struct RichTextEditor: View {
    @Binding var text: String
    
    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            TextEditor(text: $text)
            
            // Generic buttons for macOS (functionality would need NSTextView wrapper for real insert)
            HStack {
                Button(action: { text += "\n• " }) {
                    Image(systemName: "list.bullet")
                }
                Button(action: { text += "**bold**" }) {
                    Image(systemName: "bold")
                }
            }
            .padding()
        }
    }
}
#endif
