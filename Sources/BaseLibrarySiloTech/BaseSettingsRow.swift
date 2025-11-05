import SwiftUI

/// Una riga in stile "Impostazioni" riutilizzabile.
/// - Mostra un'icona SF Symbol a sinistra, all'interno di un riquadro arrotondato con background colorabile (stile iOS Impostazioni).
/// - Mostra un titolo testuale con gerarchia tipica delle liste Impostazioni.
/// - Naviga verso una view di destinazione fornita dal chiamante tramite NavigationLink.
/// - Richiede che sia presente un NavigationStack nel contesto per la navigazione.
public struct BaseSettingsRow<Destination: View>: View {
    private let title: String
    private let systemImageName: String
    private let iconBackground: Color
    private let iconForeground: Color
    private let destination: Destination

    /// Crea una riga impostazioni.
    /// - Parameters:
    ///   - title: Testo del titolo.
    ///   - systemImageName: Nome SF Symbol dell'icona a sinistra.
    ///   - iconBackground: Colore di background del riquadro icona (pieno, stile Impostazioni).
    ///   - iconForeground: Colore del simbolo (di default bianco).
    ///   - destination: View di destinazione della navigazione.
    public init(
        title: String,
        systemImageName: String,
        iconBackground: Color = .blue,
        iconForeground: Color = .white,
        @ViewBuilder destination: () -> Destination
    ) {
        self.title = title
        self.systemImageName = systemImageName
        self.iconBackground = iconBackground
        self.iconForeground = iconForeground
        self.destination = destination()
    }

    public var body: some View {
        NavigationLink(destination: destination) {
            HStack(spacing: 12) {
                iconView
                Text(title)
                    .foregroundStyle(.primary)
                    .font(.body) // più piccolo e non bold
                Spacer(minLength: 0)
                // Chevron gestito automaticamente da NavigationLink
            }
            .contentShape(Rectangle()) // migliora la tappabilità
            .padding(.vertical, 6)
        }
        .buttonStyle(.plain)
        .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))
    }

    @ViewBuilder
    private var iconView: some View {
        ZStack {
            // Contenitore con ombreggiatura morbida per effetto "bombato"
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .fill(iconBackground)
                .shadow(color: .black.opacity(0.08), radius: 6, x: 0, y: 3)  // ombra principale soft
                .shadow(color: .black.opacity(0.04), radius: 1, x: 0, y: 0)  // leggero "lift"
            Image(systemName: systemImageName)
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(iconForeground)
                .symbolRenderingMode(.monochrome)
        }
        .frame(width: 36, height: 36) // icona più piccola
    }
}

// MARK: - Preview di esempio (solo per sviluppo)
#Preview("BaseSettingsRow - Esempio") {
    NavigationStack {
        List {
            Section("Sezione di esempio") {
                BaseSettingsRow(
                    title: "Wi‑Fi",
                    systemImageName: "wifi",
                    iconBackground: .blue
                ) {
                    Text("Dettaglio Wi‑Fi")
                        .navigationTitle("Wi‑Fi")
                }

                BaseSettingsRow(
                    title: "Notifiche",
                    systemImageName: "bell.fill",
                    iconBackground: .red
                ) {
                    Text("Impostazioni Notifiche")
                        .navigationTitle("Notifiche")
                }

                BaseSettingsRow(
                    title: "Privacy",
                    systemImageName: "hand.raised.fill",
                    iconBackground: .green
                ) {
                    Text("Centro Privacy")
                        .navigationTitle("Privacy")
                }
            }
        }
        .navigationTitle("Impostazioni")
    }
}
