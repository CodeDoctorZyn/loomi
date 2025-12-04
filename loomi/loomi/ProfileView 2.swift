import SwiftUI

struct ProfileView: View {
    struct FilterOption: Identifiable {
        let id = UUID()
        let name: String
        let isEnabled: Bool
    }

    let username: String
    let profileImage: Image
    let followers: Int
    let following: Int
    let posts: Int
    let filters: [FilterOption]?

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    // Header with profile image and username
                    VStack(spacing: 8) {
                        profileImage
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(width: 120, height: 120)
                            .clipShape(Circle())
                            .shadow(radius: 5)
                        Text(username)
                            .font(.title)
                            .fontWeight(.bold)
                    }
                    .padding(.top, 30)

                    // Stats
                    HStack(spacing: 40) {
                        statView(number: followers, label: "Followers")
                        statView(number: following, label: "Following")
                        statView(number: posts, label: "Posts")
                    }

                    Divider()
                        .padding(.horizontal)

                    // Preferences summary (FilterOptions)
                    if let filters = filters, !filters.isEmpty {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Preferences")
                                .font(.headline)
                                .padding(.bottom, 4)

                            ForEach(filters) { filter in
                                HStack {
                                    Text(filter.name)
                                        .foregroundColor(.primary)
                                    Spacer()
                                    Image(systemName: filter.isEnabled ? "checkmark.circle.fill" : "circle")
                                        .foregroundColor(filter.isEnabled ? .green : .gray)
                                }
                                .padding(.vertical, 4)
                                .padding(.horizontal)
                                .background(Color(UIColor.secondarySystemBackground))
                                .cornerRadius(8)
                            }
                        }
                        .padding(.horizontal)
                    }

                    Divider()
                        .padding(.horizontal)

                    // Account actions
                    VStack(spacing: 15) {
                        Button(action: {
                            // Edit profile action
                        }) {
                            Text("Edit Profile")
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.blue)
                                .foregroundColor(.white)
                                .cornerRadius(10)
                        }

                        Button(action: {
                            // Log out action
                        }) {
                            Text("Log Out")
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.red)
                                .foregroundColor(.white)
                                .cornerRadius(10)
                        }
                    }
                    .padding(.horizontal)
                    .padding(.bottom, 30)
                }
                .navigationTitle("Profile")
                .navigationBarTitleDisplayMode(.inline)
            }
        }
    }

    private func statView(number: Int, label: String) -> some View {
        VStack {
            Text("\(number)")
                .font(.title2)
                .fontWeight(.bold)
            Text(label)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(minWidth: 70)
    }
}

struct ProfileView_Previews: PreviewProvider {
    static var previews: some View {
        ProfileView(
            username: "Jane Doe",
            profileImage: Image(systemName: "person.crop.circle.fill"),
            followers: 1234,
            following: 345,
            posts: 67,
            filters: [
                ProfileView.FilterOption(name: "Push Notifications", isEnabled: true),
                ProfileView.FilterOption(name: "Dark Mode", isEnabled: false),
                ProfileView.FilterOption(name: "Location Services", isEnabled: true)
            ]
        )
    }
}
