import SwiftUI

/// Una riga in stile "Impostazioni" riutilizzabile.
/// - Mostra un'icona SF Symbol a sinistra, all'interno di un riquadro arrotondato con background colorabile (stile iOS Impostazioni).
/// - Mostra un titolo testuale con gerarchia tipica delle liste Impostazioni.
/// - Supporta tre modalità:
///   - Navigazione verso una view di destinazione tramite NavigationLink.
///   - Apertura di un link esterno (Safari, mailto:, ecc.).
///   - Riga informativa non interattiva con testo di dettaglio a destra.
/// - Richiede che sia presente un NavigationStack nel contesto per la modalità di navigazione.
public struct BaseSettingsRow<Destination: View>: View {
    
    private enum Mode {
        case navigation
        case link(URL)
        case info(value: String?)
    }
    
    private let title: String
    private let systemImageName: String
    private let iconBackground: Color
    private let iconForeground: Color
    
    private let mode: Mode
    private let destinationBuilder: (() -> Destination)?
    
    /// Crea una riga impostazioni in modalità navigazione.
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
        @ViewBuilder destination: @escaping () -> Destination
    ) {
        self.title = title
        self.systemImageName = systemImageName
        self.iconBackground = iconBackground
        self.iconForeground = iconForeground
        self.mode = .navigation
        self.destinationBuilder = destination
    }
    
    /// Crea una riga impostazioni in modalità link esterno.
    /// - Parameters:
    ///   - title: Testo del titolo (verrà mostrato con tinta link).
    ///   - systemImageName: Nome SF Symbol dell'icona a sinistra.
    ///   - iconBackground: Colore di background del riquadro icona.
    ///   - iconForeground: Colore del simbolo (di default bianco).
    ///   - link: URL da aprire (http/https, mailto:, ecc.).
    public init(
        title: String,
        systemImageName: String,
        iconBackground: Color = .blue,
        iconForeground: Color = .white,
        link: URL
    ) where Destination == EmptyView {
        self.title = title
        self.systemImageName = systemImageName
        self.iconBackground = iconBackground
        self.iconForeground = iconForeground
        self.mode = .link(link)
        self.destinationBuilder = nil
    }
    
    /// Crea una riga impostazioni informativa (non interattiva) con un valore a destra.
    /// - Parameters:
    ///   - title: Testo del titolo.
    ///   - systemImageName: Nome SF Symbol dell'icona a sinistra.
    ///   - iconBackground: Colore di background del riquadro icona.
    ///   - iconForeground: Colore del simbolo (di default bianco).
    ///   - info: Testo informativo mostrato a destra (es. versione app).
    public init(
        title: String,
        systemImageName: String,
        iconBackground: Color = .blue,
        iconForeground: Color = .white,
        info: String?
    ) where Destination == EmptyView {
        self.title = title
        self.systemImageName = systemImageName
        self.iconBackground = iconBackground
        self.iconForeground = iconForeground
        self.mode = .info(value: info)
        self.destinationBuilder = nil
    }
    
    public var body: some View {
        Group {
            switch mode {
            case .navigation:
                if let destinationBuilder {
                    NavigationLink(destination: destinationBuilder) {
                        rowLabel(tintTitle: false)
                    }
                    .buttonStyle(.plain)
                }
            case .link(let url):
                Link(destination: url) {
                    rowLabel(tintTitle: true)
                }
            case .info(let value):
                rowLabel(tintTitle: false) {
                    if let value {
                        Text(value)
                            .foregroundStyle(.secondary)
                            .font(.body)
                    }
                }
            }
        }
        .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))
    }
    
    // MARK: - Componenti UI
    
    @ViewBuilder
    private func rowLabel(
        tintTitle: Bool,
        @ViewBuilder trailing: () -> some View = { EmptyView() }
    ) -> some View {
        HStack(spacing: 12) {
            iconView
            Text(title)
                .foregroundStyle(tintTitle ? AnyShapeStyle(.tint) : AnyShapeStyle(.primary))
                .font(.body)
            Spacer(minLength: 0)
            trailing()
        }
        .contentShape(Rectangle()) // migliora la tappabilità quando serve
        .padding(.vertical, 6)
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
            Section("Navigazione") {
                BaseSettingsRow(
                    title: "Wi‑Fi",
                    systemImageName: "wifi",
                    iconBackground: .blue
                ) {
                    Form {
                        BaseSettingsHeader(title: "Wi‑Fi", subtitle: "Wi-Fi", systemImage: "wifi", tint: .blue)
                    }
                }
            }
            
            Section("Link") {
                BaseSettingsRow<EmptyView>(
                    title: "Contatta il supporto",
                    systemImageName: "envelope.fill",
                    iconBackground: .gray,
                    iconForeground: .white,
                    link: URL(string: "mailto:support@example.com")!
                )
            }
            
            Section("Informazioni") {
                BaseSettingsRow<EmptyView>(
                    title: "Versione",
                    systemImageName: "info.circle.fill",
                    iconBackground: .gray,
                    iconForeground: .white,
                    info: "v1.1.3 (b1)"
                )
            }
        }
        .navigationTitle("Impostazioni")
    }
}
