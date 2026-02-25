//
//  RMViewModel.swift
//  RickMortyUIKit
//
//  Created by Vinay Goud Mothkula on 2/24/26.
//

import Foundation
protocol RMViewModelProtocol{
    func getDataFromServer() async
    func getRMCount() -> Int
    func getRMData(index: Int) -> RMModel?
}

class RMViewModel: RMViewModelProtocol {
    private var allData : [RMModel]? = []
    private var filteredData : [RMModel]? = []
    private var service: NetworkManagerProtocol?
    
    init(service: NetworkManagerProtocol) {
        self.service = service
    }
    
    func getDataFromServer() async {
        allData = await service?.getDataFromServer(Url: Url.baseURL.rawValue)
        filteredData = allData
    }
    
    func getRMCount() -> Int{
        return filteredData?.count ?? 0
    }
    
    func getRMData(index: Int) -> RMModel?{
        if let data = filteredData?[index]{
            return data
        }
        return nil
    }
}
