import SwiftUI
import WebKit

struct WebView: UIViewRepresentable {
    let url: URL
    func makeUIView(context: Context) -> WKWebView {
        return WKWebView()
    }
    
    func updateUIView(_ uiView: WKWebView, context: Context) {
        let request = URLRequest(url: url)
        uiView.load(request)
    }
        
}

struct ContentView: View {
    @State private var urlString: String = "https://www.google.com/?client=safari&channel=ipad_bm"
    @State private var url: URL?
    
    var body: some View {
        ZStack{
            Rectangle()
                .foregroundStyle(.black)
            VStack{
                TextField("Enter URL", text: $urlString, onCommit: loadURL)
                    .padding()
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .foregroundStyle(Color.green)
                    .fontDesign(.monospaced)
                    .shadow(color: .green, radius: 10)
  =                Button(action: loadURL) {
                    Text("Go")
                        .foregroundColor(.green)
                        .shadow(color: .green, radius: 5)
                }
                .padding(.trailing, 10)
                GroupBox(label: ZStack{Rectangle().blur(radius: /*@START_MENU_TOKEN@*/3.0/*@END_MENU_TOKEN@*/).frame(height: 30).foregroundStyle(.black);Text("Browser")
                    .foregroundColor(.green).shadow(color: .green, radius: /*@START_MENU_TOKEN@*/10/*@END_MENU_TOKEN@*/).foregroundStyle(.black)}) {
                        if let url = url {
                            WebView(url: url)
                                .background()
                        } else {
                            Text("")
                                .foregroundColor(.green)
                        }
                    }
            }
        }
    }
    
    private func loadURL() {
        if let validURL = URL(string: urlString) {
            url = validURL
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}

