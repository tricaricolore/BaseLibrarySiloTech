import SwiftUI

/// Una riga in stile "Impostazioni" riutilizzabile.
/// - Mostra un'icona SF Symbol a sinistra, all'interno di un riquadro arrotondato con background colorabile.
/// - Mostra un titolo testuale.
/// - Naviga verso una view di destinazione fornita dal chiamante tramite NavigationLink.
/// - Richiede che sia presente un NavigationStack nel contesto per la navigazione.
public struct BaseLibrarySettingsRow<Destination: View>: View {
    private let title: String
    private let systemImageName: String
    private let iconBackground: Color
    private let destination: Destination

    /// Crea una riga impostazioni.
    /// - Parameters:
    ///   - title: Testo del titolo.
    ///   - systemImageName: Nome SF Symbol dell'icona a sinistra.
    ///   - iconBackground: Colore di background del riquadro icona.
    ///   - destination: View di destinazione della navigazione.
    public init(
        title: String,
        systemImageName: String,
        iconBackground: Color = .gray.opacity(0.15),
        @ViewBuilder destination: () -> Destination
    ) {
        self.title = title
        self.systemImageName = systemImageName
        self.iconBackground = iconBackground
        self.destination = destination()
    }

    public var body: some View {
        NavigationLink(destination: destination) {
            HStack(spacing: 12) {
                iconView
                Text(title)
                    .foregroundStyle(.primary)
                    .font(.body)
                Spacer(minLength: 0)
                // Il chevron è gestito automaticamente da NavigationLink su iOS 18
            }
            .contentShape(Rectangle()) // migliora la tappabilità
            .padding(.vertical, 8)
        }
        .buttonStyle(.plain) // mantiene lo stile "lista impostazioni"
        .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))
    }

    @ViewBuilder
    private var iconView: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .fill(iconBackground)
            Image(systemName: systemImageName)
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(.primary)
                .symbolRenderingMode(.hierarchical)
                .padding(6)
        }
        .frame(width: 36, height: 36)
    }
}

// MARK: - Preview di esempio (solo per sviluppo)
#Preview("BaseLibrarySettingsRow - Esempio") {
    NavigationStack {
        List {
            Section("Sezione di esempio") {
                BaseLibrarySettingsRow(
                    title: "Profilo",
                    systemImageName: "person.circle.fill",
                    iconBackground: .blue.opacity(0.2)
                ) {
                    Text("Dettaglio Profilo")
                        .navigationTitle("Profilo")
                }

                BaseLibrarySettingsRow(
                    title: "Notifiche",
                    systemImageName: "bell.fill",
                    iconBackground: .orange.opacity(0.2)
                ) {
                    Text("Impostazioni Notifiche")
                        .navigationTitle("Notifiche")
                }

                BaseLibrarySettingsRow(
                    title: "Privacy",
                    systemImageName: "lock.fill",
                    iconBackground: .green.opacity(0.2)
                ) {
                    Text("Centro Privacy")
                        .navigationTitle("Privacy")
                }
            }
        }
        .navigationTitle("Impostazioni")
    }
}
