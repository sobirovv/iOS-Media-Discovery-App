//
//  UpcomingView.swift
//  DSMovie
//
//  Created by Dilshod Sobirov on 16/08/2026.
//

import SwiftUI

struct UpcomingView: View {
    
    let viewModel = ViewModel()
    var body: some View {
        NavigationStack {
            GeometryReader { geo in
                switch viewModel.upcomingStatus {
                case .notStarted:
                    EmptyView()
                case .fetching:
                    ProgressView()
                        .frame(width: geo.size.width, height: geo.size.height)
                case .success:
                    VerticalListView(titles: viewModel.upcomingMovies, canDelete: false)
                case .failed(let underlyingError):
                    Text(underlyingError.localizedDescription)
                }
            }
            .task {
                await viewModel.getUpcomingMovies()
            }
        }

    }
}

#Preview {
    UpcomingView()
}
