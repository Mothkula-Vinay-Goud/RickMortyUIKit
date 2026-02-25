//
//  NetworkManager.swift
//  RickMortyUIKit
//
//  Created by Vinay Goud Mothkula on 2/24/26.
//


import UIKit
protocol NetworkManagerProtocol{
    func getDataFromServer(Url: String) async -> [RMModel]?
}
class NetworkManager: NetworkManagerProtocol {
    func getDataFromServer(Url: String) async -> [RMModel]?{
        guard let serverResponse = URL(string: Url) else{
            return nil
        }
        do{
            let (data, response) = try await URLSession.shared.data(from: serverResponse)
            
            if let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode != 200 {
                return nil
            }
            
            let postList =  try JSONDecoder().decode(RMResponse.self, from: data)
            return postList.results ?? []
        }catch{
            print("Error in getting data from server")
            return nil
        }
    }
}
    
//    func getImageFromServer(Url: String) async -> UIImage?{
//        
//        var url = ""
//        guard let serverResponse = URL(string: Url) else{
//            return nil
//        }
//        do{
//            let (data,response) = try await URLSession.shared.data(from: serverResponse)
//            if let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode != 200 {
//                return nil
//            }
//             
//            let dogImageList = try JSONDecoder().decode(DogImage.self, from: data)
//            url = dogImageList.message
//            
//            guard let finalUrl = URL(string: url) else{
//                return nil
//            }
//            
//            let (data1,response1) = try await URLSession.shared.data(from: finalUrl)
//            let image = UIImage(data: data1)
//            return image
//   
//            
//        }catch{
//            print("Error in getting data from server")
//        }
//        return nil
//    }


