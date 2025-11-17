import SwiftUI
import AVKit

struct shuffleCell: View {
    
    let videoIndex: Int
    @State private var player: AVPlayer?
    
    var body: some View {
        ZStack {
            if let player = player {
                VideoPlayer(player: player)
                    .scaledToFill()
                    .containerRelativeFrame([.horizontal, .vertical])
                    .clipped()
                    .ignoresSafeArea()
            } else {
                Color.black
                    .ignoresSafeArea()
            }
            
            // Top left SHUFFLE title
            VStack {
                HStack {
                    Text("SHUFFLE")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundColor(.white)
                        .padding(.leading, 20)
                        .padding(.top, 60)
                    Spacer()
                }
                Spacer()
            }
            
            // Bottom right buttons
            HStack {
                Spacer()
                VStack(alignment: .trailing) {
                    Spacer()
                    
                    // Save the look button
                    Button(action: {}) {
                        HStack(spacing: 5) {
                            Text("Save the look")
                                .font(.system(size: 16, weight: .regular))
                                .foregroundColor(.white)
                            
                            Image(systemName: "heart")
                                .foregroundColor(.white)
                                .font(.system(size: 16))
                        }
                        .padding(.horizontal, 10)
                        .padding(.vertical, 10)
                        .background(Color.black.opacity(0.25))
                        .cornerRadius(0)
                    }
                    
                    // Clothing icons with background
                    HStack(spacing: 5) {
                        // Pants button
                        NavigationLink(destination: ProductDetailView(productName: "Pants")) {
                            Image("pants")
                                .resizable()
                                .frame(width: 60, height: 60)
                        }
                        
                        // Hamper button
                        NavigationLink(destination: ProductDetailView(productName: "Hamper")) {
                            Image("hamper")
                                .resizable()
                                .frame(width: 60, height: 60)
                        }
                        
                        // Boots button
                        NavigationLink(destination: ProductDetailView(productName: "Boots")) {
                            Image("boots")
                                .resizable()
                                .frame(width: 60, height: 60)
                        }
                    }
                    .padding(.horizontal, 10)
                    .padding(.vertical, 8)
                    .background(Color.black.opacity(0.25))
                    .cornerRadius(0)
                }
            }
            .padding()
            .padding(.bottom, 80)
        }
        .onAppear {
            setupPlayer()
        }
        .onDisappear {
            player?.pause()
            player = nil
        }
    }
    
    private func setupPlayer() {
        // Stop any existing player first
        player?.pause()
        player = nil
        
        // Determine which video to play based on the index
        let videoInfo = getVideoInfo(for: videoIndex)
        
        guard let url = Bundle.main.url(forResource: videoInfo.name, withExtension: videoInfo.extension) else {
            print("\(videoInfo.name).\(videoInfo.extension) not found!")
            return
        }
        
        let player = AVPlayer(url: url)
        
        // Enable looping
        player.actionAtItemEnd = .none
        NotificationCenter.default.addObserver(forName: .AVPlayerItemDidPlayToEndTime,
                                               object: player.currentItem,
                                               queue: .main) { _ in
            player.seek(to: .zero)
            player.play()
        }
        
        if videoIndex == 1 {
            player.isMuted = true
        }
        player.play()
        
        self.player = player
    }
    
    private func getVideoInfo(for index: Int) -> (name: String, extension: String) {
        switch index {
        case 0:
            return ("videoo2", "mov")
        case 1:
            return ("videoo1", "mov")
        default:
            return ("videoo2", "mov")
        }
    }
}

// Simple Product Detail View
struct ProductDetailView: View {
    let productName: String
    
    var body: some View {
        VStack {
            Text(productName)
                .font(.system(size: 32, weight: .bold))
                .padding()
            
            
            
            Spacer()
        }
        .padding()
        .navigationBarTitleDisplayMode(.inline)
        
    }
}

#Preview {
    NavigationStack {
        shuffleCell(videoIndex: 0)
    }
}
