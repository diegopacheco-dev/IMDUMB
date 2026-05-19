//
//  MovieImagesDTO.swift
//  IMDUMB
//
//  Created by Diego Pacheco on 19/05/26.
//

import Foundation

struct MovieImagesDTO: Decodable {
    
    let backdrops: [ImageDTO]
    
}

struct ImageDTO: Decodable {
    
    let filePath: String
    
    enum CodingKeys: String, CodingKey {
        case filePath = "file_path"
    }
    
}
