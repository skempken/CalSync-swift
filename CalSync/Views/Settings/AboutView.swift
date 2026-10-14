import SwiftUI

/// About/Info view.
struct AboutView: View {
    var body: some View {
        VStack(spacing: 20) {
            // App Icon
            Image(systemName: "calendar.badge.clock")
                .font(.system(size: 64))
                .foregroundStyle(.blue)

            // App Name & Version
            VStack(spacing: 4) {
                Text(Constants.appName)
                    .font(.title)
                    .fontWeight(.bold)

                Text("Version \(Constants.version)")
                    .foregroundStyle(.secondary)
            }

            // Description
            Text("Syncs placeholder events between multiple calendars.")
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
                .padding(.horizontal)

            Spacer()

            // Copyright
            Text(verbatim: Constants.copyright)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview {
    AboutView()
}
