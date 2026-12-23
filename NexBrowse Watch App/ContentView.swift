import SwiftUI
import Combine
import AuthenticationServices

final class Browser: ObservableObject {
    private var session: ASWebAuthenticationSession?

    func open(_ url: URL) {
        let s = ASWebAuthenticationSession(url: url, callbackURLScheme: nil) { _, _ in }
        // Skips the "wants to sign in" popup. Logins are not saved.
        s.prefersEphemeralWebBrowserSession = true
        session = s   // keep it alive while the page is open
        s.start()
    }
}

struct ContentView: View {
    @StateObject private var browser = Browser()
    @AppStorage("history") private var historyData = ""

    private var history: [String] {
        historyData.split(separator: "\n").map(String.init)
    }

    var body: some View {
        NavigationStack {
            List {
                TextFieldLink(prompt: Text("Search or URL")) {
                    Label("Search", systemImage: "magnifyingglass")
                } onSubmit: { typed in
                    go(typed)   // searches as soon as you press Done
                }

                if !history.isEmpty {
                    Section("Recent") {
                        ForEach(history, id: \.self) { item in
                            Button { go(item) } label: { Text(item).lineLimit(2) }
                        }
                        Button("Clear", role: .destructive) { historyData = "" }
                    }
                }
            }
            .navigationTitle("NexBrowse")
        }
    }

    private func go(_ input: String) {
        let query = input.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !query.isEmpty, let url = makeURL(query) else { return }

        var items = history.filter { $0 != query }
        items.insert(query, at: 0)
        historyData = items.prefix(8).joined(separator: "\n")

        browser.open(url)
    }

    private func makeURL(_ query: String) -> URL? {
        let lower = query.lowercased()
        if lower.hasPrefix("http://") || lower.hasPrefix("https://") {
            return URL(string: query)
        }
        if !query.contains(" "), query.contains(".") {
            return URL(string: "https://" + query)
        }
        var search = URLComponents(string: "https://www.google.com/search")
        search?.queryItems = [URLQueryItem(name: "q", value: query)]
        return search?.url
    }
}

