import SwiftUI



// MARK: - Fire

struct FireCapsuleView: View {

    var body: some View {
        CapsuleEmojiView(
            emoji: "🔥"
        )
    }
}

// MARK: - Bicep

struct BicepCapsuleView: View {

    var body: some View {
        CapsuleEmojiView(
            emoji: "💪"
        )
    }
}

// MARK: - Smile

struct SmileCapsuleView: View {

    var body: some View {
        CapsuleEmojiView(
            emoji: "😊"
        )
    }
}

// MARK: - Crying

struct CryingCapsuleView: View {

    var body: some View {
        CapsuleEmojiView(
            emoji: "😢"
        )
    }
}

// MARK: - Skull

struct SkullCapsuleView: View {

    var body: some View {
        CapsuleEmojiView(
            emoji: "💀"
        )
    }
}

// MARK: - Shared Emoji Capsule

struct CapsuleEmojiView: View {

    let emoji: String

    var body: some View {

        ZStack {

            // Background Emoji

            Text(emoji)
                .font(.system(size: 72))

            // Glass Capsule

            Capsule()
                .fill(.clear)
                .frame(
                    width: 120,
                    height: 152
                )
                .glassEffect()

            // Foreground Emoji

            Text(emoji)
                .font(.system(size: 72)

                )
        }
    }
}

// MARK: - Inactive Capsule Medium

struct InactiveCapsuleMedium: View {

    var body: some View {

        Capsule()
            .fill(
                Color.gray.opacity(0.12)
            )
            .frame(
                width: 72,
                height: 86
            )

    }
}

// MARK: - Inactive Capsule Small

struct InactiveCapsuleSmall: View {

    var body: some View {

        Capsule()
            .fill(
                Color.gray.opacity(0.12)
            )
            .frame(
                width: 40,
                height: 52
            )

    }
}

// MARK: - Preview

#Preview {

    ZStack {

        Color(.systemBackground)
            .ignoresSafeArea()

        HStack(spacing: 20) {

            FireCapsuleView()

            VStack(spacing: 12) {
                BicepCapsuleView()
                SmileCapsuleView()
            }

            VStack(spacing: 12) {
                CryingCapsuleView()
                SkullCapsuleView()
            }

            VStack(spacing: 12) {
                InactiveCapsuleMedium()
                InactiveCapsuleSmall()
            }

        }

    }

}

