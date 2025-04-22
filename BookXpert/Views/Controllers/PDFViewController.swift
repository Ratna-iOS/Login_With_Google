//
//  PdfViewController.swift
//  BookXpert
//
//  Created by chetu on 18/04/25.
//

import UIKit
import PDFKit

class PDFViewController: UIViewController {

    var pdfView: PDFView!

    override func viewDidLoad() {
        super.viewDidLoad()

        // Initialize PDFView
        pdfView = PDFView(frame: self.view.bounds)
        pdfView.autoScales = true
        self.view.addSubview(pdfView)
        // Load PDF from URL
        fetchPdfData()
    }
    func fetchPdfData(){
        if let url = URL(string: "https://fssservices.bookxpert.co/GeneratedPDF/Companies/nadc/2024-2025/BalanceSheet.pdf") {
            let task = URLSession.shared.dataTask(with: url) { data, response, error in
                if let data = data, let document = PDFDocument(data: data) {
                    DispatchQueue.main.async {
                        self.pdfView.document = document
                    }
                } else {
                    print("Failed to load PDF: \(error?.localizedDescription ?? "Unknown error")")
                }
            }
            task.resume()
        }
    }
}
