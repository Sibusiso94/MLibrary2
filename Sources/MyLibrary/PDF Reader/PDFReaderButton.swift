import SwiftUI

/**A button that allows you to fetch the URL of a PDF file only.
 
 Tapping on the button opens the files on the physical device allowing user to select one file
 
 - Important: The button will only expect a`buttonTitle`. the `action: (URL?, Error?) -> ()` will return the PDF's Doument as a `URL` or an `Error`.
 ````
 PDFReaderButton(buttonTitle: "import") { url, error in
     
 }
 ````
 */

public struct PDFReaderButton: View {
    @State private var presentImporter = false
    var buttonTitle: String
    var action: (URL?, Error?) -> ()
    
    public init(buttonTitle: String, action: @escaping (URL?, Error?) -> ()) {
        self.buttonTitle = buttonTitle
        self.action = action
    }
    
    public var body: some View {
        VStack {
            Button(buttonTitle) {
                presentImporter = true
            }
            .fileImporter(isPresented: $presentImporter, allowedContentTypes: [.pdf]) { result in
                switch result {
                case .success(let url):
                    action(url, nil)
                case .failure(let error):
                    action(nil, error)
                }
            }
        }
    }
}

#Preview {
    PDFReaderButton(buttonTitle: "Import") { _, _ in
        
    }
}
