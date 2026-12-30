# HomeManager

Flutter-App zur Organisation von Haushalt und Alltag. Enthalten sind alle 29 vereinbarten Bereiche – von Haushalt, Vorräten und Einkauf über Kalender, Finanzen und Familie bis Wäsche, Reinigungsmittel, Lebensmittel, Pflanzen, Sicherheit, Feiern, Verträge und Energie.

## Projekt lokal vorbereiten und starten
1. Flutter SDK und Android Studio installieren.
2. Repository in Android Studio öffnen.
3. Im Projektordner einmalig die Android-Projektdateien erzeugen: `flutter create --platforms=android --project-name homemanager .`
4. Danach `flutter pub get` und `flutter run` ausführen.

Ein GitHub-Actions-Workflow führt bei Änderungen automatisch `flutter analyze` und einen Android-Debug-Build aus. Wenn der Build erfolgreich ist, liegt die APK als Workflow-Artefakt bereit.

## Stand dieser ersten Codebasis
Alle 29 Bereiche besitzen individuelle Eingabefelder. Einträge können angelegt, bearbeitet, gelöscht, durchsucht und als erledigt markiert werden. Speicherung erfolgt lokal mit SharedPreferences.

Noch nicht enthalten sind geräteübergreifende Synchronisation, echte Push-Erinnerungen, Foto-/Datei-Uploads, automatische Prospekt- und Preisabfragen, Kalender-Schnittstellen und echte KI-Funktionen. Diese Integrationen brauchen weitere Arbeit. Backups/Export und Datenschutzfunktionen sollten vor produktivem Einsatz ergänzt werden.
