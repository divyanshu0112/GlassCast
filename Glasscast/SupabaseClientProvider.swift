//
//  SupabaseClientProvider.swift
//  Glasscast
//
//  Created by Apple on 17/01/26.
//

import Supabase
import UIKit

final class SupabaseClientProvider {
    static let shared = SupabaseClient(
        supabaseURL: URL(string: AppConfig.supabaseURL)!,
        supabaseKey: AppConfig.supabaseKey
    )
}
import Foundation
import Supabase

let supabase = SupabaseClient(
    supabaseURL: URL(string: AppConfig.supabaseURL)!,
    supabaseKey: AppConfig.supabaseKey
)
