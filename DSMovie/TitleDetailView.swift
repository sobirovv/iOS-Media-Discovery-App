//
//  TitleDetailView.swift
//  DSMovie
//
//  Created by Dilshod Sobirov on 01/06/2026.
//

import SwiftUI
import SwiftData

struct TitleDetailView: View {
    @Environment(\.dismiss) var dismiss
    let title: Title
    var titleName: String {
        return (title.name ?? title.title) ?? ""
    }
    let viewModel = ViewModel()
    @Environment(\.modelContext) var modelContext
    
    var body: some View {
        GeometryReader { geometry in
            switch viewModel.videoIdStatus {
            case .notStarted:
                EmptyView()
            case .fetching:
                ProgressView()
                    .frame(width: geometry.size.width, height: geometry.size.height)
            case .success:
                ScrollView{
                    LazyVStack(alignment: .leading) {
                        YoutubePlayer(videoId: viewModel.videoId)
                            .aspectRatio(1.3, contentMode: .fit)
                        
                        
                        Text(titleName)
                            .bold(true)
                            .font(.title2)
                            .padding(5)
                            //.padding(.top, -20)
                        
                        Text(title.overview ?? "")
                            .padding(5)
                        
                        
                        HStack {
                            Spacer()
                            
                            
                            Button {
                                let saveTitle = title
                                saveTitle.title = titleName
                                modelContext.insert(saveTitle)
                                try? modelContext.save()
                                dismiss()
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
                            Spacer()
                            
                        }
                        
                    }
                }
            case .failed(let underlyingError):
                Text(underlyingError.localizedDescription)
            }
        }
        .task {
            await viewModel.getVideoId(for: titleName)
        }
    }
}

#Preview {
    TitleDetailView(title: Title.previewTitles[0])
}
