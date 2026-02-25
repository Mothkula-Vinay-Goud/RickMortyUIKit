//
//  ViewController.swift
//  RickMortyUIKit
//
//  Created by Vinay Goud Mothkula on 2/24/26.
//

import UIKit

class RMViewController: UIViewController {
    
    private let tableView = UITableView()
    private var objRMViewModel : RMViewModelProtocol?
    
    init(objRMViewModel : RMViewModelProtocol? = nil){
        super.init(nibName: nil, bundle: nil)
        self.objRMViewModel = objRMViewModel
    }
    required init(coder: NSCoder) {
        fatalError("ienit(coder:) has not been implemented")
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        setupTableView()
        Task{
            await objRMViewModel?.getDataFromServer()
            DispatchQueue.main.async {
                self.tableView.reloadData()
            }
        }
    }
    
    private func setupTableView() {
        
        // Add tableview to view
        view.addSubview(tableView)
        
        // Disable autoresizing mask
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.rowHeight = 100
        
        // Constraints
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
        
        // Register default cell
        tableView.register(AnimalTableViewCell.self,
                           forCellReuseIdentifier: "AnimalTableViewCell")
        
        // Set delegate & datasource
        tableView.delegate = self
        tableView.dataSource = self
    }
}

// MARK: - UITableViewDataSource & Delegate

extension RMViewController: UITableViewDataSource, UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return objRMViewModel?.getRMCount() ?? 0
    }
        

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "AnimalTableViewCell") as! AnimalTableViewCell
        var selectedCharacter = objRMViewModel?.getRMData(index: indexPath.row)
        cell.configure(imageURL: selectedCharacter?.image, name: selectedCharacter?.name , species: selectedCharacter?.species)
        return cell
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let selectedCharacter = objRMViewModel?.getRMData(index: indexPath.row)
        if let selectedCharacter{
            let vc = CharacterDetailViewController(character:  selectedCharacter)
            self.navigationController?.pushViewController(vc, animated: true)
        }
        
    }

}

