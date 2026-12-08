//
//  HomeView.swift
//  DSMovie
//
//  Created by Dilshod Sobirov on 27/12/2025.
//

import SwiftUI
import SwiftData

struct HomeView: View {
    
    let viewModel = ViewModel()
    @State private var titleDetailPath = NavigationPath()
    @Environment(\.modelContext) var modelContext
    
    var body: some View {
        NavigationStack(path: $titleDetailPath) {
            GeometryReader { geo in
                ScrollView(.vertical) {
                    switch viewModel.homeStatus {
                    case .notStarted:
                        EmptyView()
                    case .fetching:
                        ProgressView()
                            .frame(width: geo.size.width, height: geo.size.height)
                    case .success:
                        LazyVStack {
                            
                            AsyncImage(url: URL(string: viewModel.heroTitle.posterPath ?? "")) { image in
                                image
                                    .resizable()
                                    .scaledToFill()
                                    .overlay{
                                        LinearGradient(
                                            stops: [Gradient.Stop(color: .clear, location: 0.8),
                                                    Gradient.Stop(color: .gradient, location: 1)],
                                                    startPoint: .top,
                                                    endPoint: .bottom)
                                    }
                            } placeholder: {
                                ProgressView()
                                    .frame(width: geo.size.width, height: geo.size.height)
                            }
                            .frame(width: geo.size.width, height: geo.size.height * 0.80)
                            .clipped()
                            
                            VStack {
                                Button {
                                    titleDetailPath.append(viewModel.heroTitle)
                                } label: {
                                    HStack(spacing: 12) {
                                        Image(systemName: "play.fill")
                                            .font(.title2)
                                            .bold()
                                        
                                        Text(Constants.playString)
                                            .font(.title3)
                                            .bold()
                                    }
                                    .foregroundStyle(.buttonFill)
                                    .frame(maxWidth: 380)
                                    .padding(.vertical, 14)
                                    .background {
                                        RoundedRectangle(cornerRadius: 10, style: .continuous)
                                            .fill(.buttonText)
                                    }
                                }
                                
                                Button {
                                    modelContext.insert(viewModel.heroTitle)
                                    try? modelContext.save()
                                } label: {
                                    HStack(spacing: 12) {
                                        Image(systemName: "square.and.arrow.down")
                                            .font(.title2)
                                            .bold()
                                        
                                        Text(Constants.downloadString)
                                            .font(.title3)
                                            .bold()
                                    }
                                    .foregroundStyle(.white)
                                    .frame(maxWidth: 380)
                                    .padding(.vertical, 14)
                                    .background {
                                        RoundedRectangle(cornerRadius: 10, style: .continuous)
                                            .fill(.downloadButton)
                                    }
                                }
                            }
                            
                            HorizontalListView(header: Constants.trendingMovieString, titles: viewModel.trendingMovies){
                                title in titleDetailPath.append(title)
                            }
                            HorizontalListView(header: Constants.trendingTVString, titles: viewModel.trendingTV) {
                                title in titleDetailPath.append(title)
                            }
                            HorizontalListView(header: Constants.topRatedMovieString, titles: viewModel.topRatedMovies) {
                                title in titleDetailPath.append(title)
                            }
                            HorizontalListView(header: Constants.topRatedTVString, titles: viewModel.topRatedTV) {
                                title in titleDetailPath.append(title)
                            }
                        }
                        
                    case .failed(let error):
                        Text("Error: \(error.localizedDescription)")
                    }
                    
                   
                }
                .ignoresSafeArea(edges: .top)
                .task {
                    await viewModel.getTitles()
                }
                .navigationDestination(for: Title.self) { title in
                        TitleDetailView(title: title)
                }
            }
        }
    }
}

#Preview {
    HomeView()
}
