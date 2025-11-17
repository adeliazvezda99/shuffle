import SwiftUI

struct MainTabView: View {
@State private var selectedTab = 0
    var body: some View {
        TabView (selection: $selectedTab) {
            Text ("Home")
                .tabItem{
                    VStack{
                        Image(systemName: selectedTab == 0 ? "house.fill" : "house")
                            .environment(\.symbolVariants, selectedTab == 0 ? .fill : .none)
                        Text ("Home")
                    }
        }
                .onAppear {selectedTab = 0}
                .tag(0)
            
            shuffleView ()
                .tabItem{
            VStack{
                Image(systemName: selectedTab == 1 ? "play.fill" : "play")
                    .environment(\.symbolVariants, selectedTab == 1 ? .fill : .none)
                        Text ("Shuffle")
            }
                }
                .onAppear {selectedTab = 1}
                .tag(1)
            
            Text ("Menu")
                .tabItem{
            VStack{
                Image(systemName: "text.magnifyingglass")
                        Text ("Menu")
            }
                }
                .onAppear {selectedTab = 2}
                .tag(2)
            
            Text ("Cart")
                .tabItem{
            VStack{
                Image(systemName: selectedTab == 3 ? "cart.fill" : "cart")
                    .environment(\.symbolVariants, selectedTab == 3 ? .fill : .none)
                        Text ("Cart")
            }
                }
                .onAppear {selectedTab = 3}
                .tag(3)
            
            Text ("Account")
                .tabItem{
            VStack{
                Image(systemName: selectedTab == 4 ? "person.fill" : "person")
                    .environment(\.symbolVariants, selectedTab == 4 ? .fill : .none)
                        Text ("Account")
            }
                }
                .onAppear {selectedTab = 4}
                .tag(4)
        }
        .tint(.black)
      
    }
}

#Preview {
    MainTabView()
}
