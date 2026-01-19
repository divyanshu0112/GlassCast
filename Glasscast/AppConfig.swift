//
//  AppConfig.swift
//  Glasscast
//
//  Created by Apple on 17/01/26.
//

import Foundation

enum AppConfig {
    static let supabaseURL: String = {
        Bundle.main.object(forInfoDictionaryKey: "SUPABASE_URL") as? String ?? ""
    }()
    
    static let supabaseKey: String = {
        Bundle.main.object(forInfoDictionaryKey: "SUPABASE_ANON_KEY") as? String ?? ""
    }()
    static let weatherAPIKey: String = {
           Bundle.main.object(forInfoDictionaryKey: "OPEN_WEATHER_API_KEY") as? String ?? ""
       }()
}
