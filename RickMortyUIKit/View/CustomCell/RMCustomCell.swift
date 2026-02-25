import UIKit

class AnimalTableViewCell: UITableViewCell {
    
    
    
    // MARK: - UI Elements
    
    private let animalImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 8
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    private let nameLabel: UILabel = {
        let label = UILabel()
        label.font = .boldSystemFont(ofSize: 18)
        label.textColor = .label
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let speciesLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14)
        label.textColor = .secondaryLabel
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    // MARK: - Init
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    override func prepareForReuse() {
        super.prepareForReuse()
        animalImageView.image = nil
    }
    
    // MARK: - Setup
    
    private func setupUI() {
        
        contentView.addSubview(animalImageView)
        contentView.addSubview(nameLabel)
        contentView.addSubview(speciesLabel)
        
        NSLayoutConstraint.activate([
            
            // Image (Left Side)
            animalImageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            animalImageView.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            animalImageView.widthAnchor.constraint(equalToConstant: 80),
            animalImageView.heightAnchor.constraint(equalToConstant: 80),
            
            // Name Label (Top Right)
            nameLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            nameLabel.leadingAnchor.constraint(equalTo: animalImageView.trailingAnchor, constant: 16),
            nameLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            
            // Species Label (Below Name)
            speciesLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 6),
            speciesLabel.leadingAnchor.constraint(equalTo: nameLabel.leadingAnchor),
            speciesLabel.trailingAnchor.constraint(equalTo: nameLabel.trailingAnchor),
            speciesLabel.bottomAnchor.constraint(lessThanOrEqualTo: contentView.bottomAnchor, constant: -20)
        ])
    }
    
    // MARK: - Configure
    
    func configure(imageURL: String?, name: String?, species: String?) {
        
        nameLabel.text = name
        speciesLabel.text = species
        Task{
            await loadImage(from: imageURL)
        }
    }
    
    private func loadImage(from urlString: String?) async {
        
        guard let urlString, let url = URL(string: urlString) else { return }
        
            do {
                let (data, _) = try await URLSession.shared.data(from: url)
                
                if let image = UIImage(data: data){
                    animalImageView.image = image
                }
                
            } catch {
                print("Error loading image")
            }
        
    }
    
    
}
