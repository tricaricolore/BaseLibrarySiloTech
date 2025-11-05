import SwiftUI

/// Header in stile "Impostazioni" da usare come prima riga di un Form/List.
/// Replica il blocco con icona grande, titolo in evidenza e descrizione multilinea.
public struct BaseSettingsHeader: View {
    
    public let title: LocalizedStringKey
    public let subtitle: LocalizedStringKey
    public let systemImage: String
    public var tint: Color
    public var cornerRadius: CGFloat
    
    /// Crea l'header.
    /// - Parameters:
    ///   - title: Titolo principale (es. "Generali").
    ///   - subtitle: Testo descrittivo multilina.
    ///   - systemImage: SF Symbol per l'icona (default "gearshape").
    ///   - tint: Colore base del riquadro icona (default grigio).
    ///   - cornerRadius: Raggio della card (default 28).
    public init(
        title: LocalizedStringKey,
        subtitle: LocalizedStringKey,
        systemImage: String = "gearshape",
        tint: Color = .gray,
        cornerRadius: CGFloat = 28
    ) {
        self.title = title
        self.subtitle = subtitle
        self.systemImage = systemImage
        self.tint = tint
        self.cornerRadius = cornerRadius
    }
    
    public var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            iconTile
                .accessibilityHidden(true)
            
            VStack(alignment: .leading, spacing: 8) {
                Text(title)
                    .font(.system(.title, design: .rounded))
                    .fontWeight(.heavy)
                    .foregroundStyle(.primary)
                
                Text(subtitle)
                    .font(.body)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 22)
        .padding(.vertical, 24)
        .background {
            RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                .fill(cardBackgroundColor)
                .overlay(
                    RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                        .stroke(separatorStrokeColor, lineWidth: 0.5)
                )
        }
        // Integrazione con Form/List (stile raggruppato)
        .listRowInsets(EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0))
        .listRowSeparator(.hidden)
        .listRowBackground(Color.clear)
        .accessibilityElement(children: .combine)
    }
    
    // MARK: - Subviews
    
    private var iconTile: some View {
        RoundedRectangle(cornerRadius: 14, style: .continuous)
            .fill(
                LinearGradient(
                    colors: [
                        tint.opacity(0.92),
                        tint.opacity(0.70)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .overlay(
                Image(systemName: systemImage)
                    .font(.system(size: 30, weight: .semibold))
                    .foregroundStyle(.white)
            )
            .frame(width: 64, height: 64)
            .overlay(
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .stroke(.white.opacity(0.12), lineWidth: 0.5)
            )
            .shadow(color: .black.opacity(0.06), radius: 6, x: 0, y: 3)
    }
    
    // MARK: - Colors
    
    private var cardBackgroundColor: Color {
#if canImport(UIKit)
        Color(uiColor: .secondarySystemGroupedBackground)
#else
        Color.secondary.opacity(0.12)
#endif
    }
    
    private var separatorStrokeColor: Color {
#if canImport(UIKit)
        Color(uiColor: .separator).opacity(0.18)
#else
        Color.primary.opacity(0.12)
#endif
    }
}

// MARK: - Preview

#Preview("BaseSettingsHeader") {
    NavigationStack {
        Form {
            BaseSettingsHeader(
                title: "Generali",
                subtitle: "Gestisci la configurazione e le preferenze globali di iPhone, come gli aggiornamenti software, la lingua del dispositivo, CarPlay, AirDrop e altro ancora.",
                systemImage: "gearshape",
                tint: .gray
            )
        }
    }
}
