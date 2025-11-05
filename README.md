# BaseLibrarySiloTech

Componenti grafici riutilizzabili per app iOS basati esclusivamente su SwiftUI e API ufficiali.
Supporto piattaforme: iOS 18 e successivi (testato fino a iOS 26).

## Caratteristiche

- Solo SwiftUI, nessuna dipendenza esterna.
- Componenti in stile “Impostazioni” di iOS.
- API pubbliche pensate per il riuso in più progetti.

## Requisiti

- iOS 18 o successivo (compatibile con iOS 18–26)
- Xcode 16 o successivo
- Swift 6.2 (SwiftPM)

## Installazione (Swift Package Manager)

1. Apri il progetto della tua app in Xcode.
2. Vai su File > Add Package Dependencies…
3. Inserisci l’URL del repository GitHub del pacchetto:
   https://github.com/<URL-REPO>
4. Seleziona la regola di versione (consigliato: “Up to Next Major”) a partire dal primo tag disponibile (es. `v0.1.0`).
5. Conferma l’aggiunta del prodotto “BaseLibrarySiloTech” al target della tua app.

> Suggerimento: pubblica tag SemVer (ad esempio `v0.1.0`, `v1.0.0`) per una risoluzione stabile del pacchetto.

## Utilizzo rapido

Importa il modulo ed utilizza la view `BaseLibrarySettingsRow` all’interno di un `NavigationStack`:

```swift
import SwiftUI
import BaseLibrarySiloTech

struct ContentView: View {
    var body: some View {
        NavigationStack {
            List {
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
            }
            .navigationTitle("Impostazioni")
        }
    }
}
