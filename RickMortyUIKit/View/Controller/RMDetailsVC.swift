//
//  RMDetailsVC.swift
//  RickMortyUIKit
//
//  Created by Vinay Goud Mothkula on 2/24/26.
//

import UIKit

class CharacterDetailViewController: UIViewController {
    
    private let character: RMModel
    
    // MARK: - Init
    init(character: RMModel) {
        self.character = character
        super.init(nibName: nil, bundle: nil)
        self.title = character.name
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - UI Elements
    
    private let scrollView = UIScrollView()
    private let contentStack = UIStackView()
    
    private let imageView = UIImageView()
    private let speciesLabel = UILabel()
    private let statusLabel = UILabel()
    private let originLabel = UILabel()
    private let typeLabel = UILabel()
    private let createdLabel = UILabel()
    
    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setupUI()
        configure()
    }
    
    // MARK: - Setup
    
    private func setupUI() {
        
        // ScrollView
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrollView)
        
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
        
        // StackView
        contentStack.axis = .vertical
        contentStack.spacing = 12
        contentStack.translatesAutoresizingMaskIntoConstraints = false
        
        scrollView.addSubview(contentStack)
        
        NSLayoutConstraint.activate([
            contentStack.topAnchor.constraint(equalTo: scrollView.topAnchor, constant: 16),
            contentStack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            contentStack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            contentStack.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor, constant: -16),
            contentStack.widthAnchor.constraint(equalTo: view.widthAnchor, constant: -32)
        ])
        
        // ImageView
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.heightAnchor.constraint(equalToConstant: 300).isActive = true
        
        // Label styling
        [speciesLabel, statusLabel, originLabel, typeLabel, createdLabel].forEach {
            $0.numberOfLines = 0
            $0.font = .systemFont(ofSize: 16)
        }
        
        contentStack.addArrangedSubview(imageView)
        contentStack.addArrangedSubview(speciesLabel)
        contentStack.addArrangedSubview(statusLabel)
        contentStack.addArrangedSubview(originLabel)
        contentStack.addArrangedSubview(typeLabel)
        contentStack.addArrangedSubview(createdLabel)
    }
    
    // MARK: - Configure
    
    private func configure() {
        
        // Load Image (Basic URL loading)
        if let url = URL(string: character.image ?? "") {
            URLSession.shared.dataTask(with: url) { data, _, _ in
                if let data = data {
                    DispatchQueue.main.async {
                        self.imageView.image = UIImage(data: data)
                    }
                }
            }.resume()
        }
        
        speciesLabel.text = "Species: \(character.species ?? "")"
        statusLabel.text = "Status: \(character.status ?? "")"
        originLabel.text = "Origin: \(character.origin?.name ?? "")"
        
        if let type = character.type, !type.isEmpty {
            typeLabel.text = "Type: \(type)"
        } else {
            typeLabel.isHidden = true
        }
        
        createdLabel.text = "Created: \(formatDate(character.created ?? ""))"
    }
    
    // MARK: - Date Formatter
    
    private func formatDate(_ isoString: String) -> String {
        let isoFormatter = ISO8601DateFormatter()
        if let date = isoFormatter.date(from: isoString) {
            let formatter = DateFormatter()
            formatter.dateStyle = .medium
            formatter.timeStyle = .short
            return formatter.string(from: date)
        }
        return isoString
    }
}
