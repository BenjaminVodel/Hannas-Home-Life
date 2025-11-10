//
//  FragenViewModel.swift
//  HannasHomeLife
//
//  Created by Benjamin Vodel on 08.11.25.
//
// swiftlint:disable type_body_length
import Foundation

class QuestionViewModel: ObservableObject {
    @Published var questions: [QuestionModel] = []
    @Published var selectedAnswer: Int?
    
    func loadQuestions() {
        questions = [
            QuestionModel(
                question: "Was ist eine Variable in Swift?",
                answers: ["Ein fester Wert", "Ein Methodenaufruf", "Ein Datentyp", "Ein sich änderbarer Speicherplatz"],
                correctAnswer: 3
            ),
            QuestionModel(
                question: "Was macht das Schlüsselwort 'let' in Swift?",
                answers: ["Deklariert eine Konstante", "Erzeugt eine Schleife", "Startet eine Funktion", "Löscht eine Variable"],
                correctAnswer: 0
            ),
            QuestionModel(
                question: "Was ist ein Optional in Swift?",
                answers: ["Ein alternativer Datentyp", "Eine Art von Fehler", "Ein View-Modell", "Ein Wert, der nil sein kann"],
                correctAnswer: 3
            ),
            QuestionModel(
                question: "Wofür wird 'guard' in Swift verwendet?",
                answers: ["Zum Erstellen von Schleifen", "Für frühes Beenden bei Bedingungen", "Für Speicherfreigabe", "Zum Importieren von Frameworks"],
                correctAnswer: 1
            ),
            QuestionModel(
                question: "Was ist ein Array?",
                answers: ["Ein einzelner Wert", "Eine Sammlung von Werten", "Ein Dictionary", "Ein View"],
                correctAnswer: 1
            ),
            QuestionModel(
                question: "Was ist eine Funktion?",
                answers: ["Ein Wertspeicher", "Ein Projekt", "Ein View", "Ein Codeblock mit Wiederverwendung"],
                correctAnswer: 3
            ),
            QuestionModel(
                question: "Was ist eine Schleife?",
                answers: ["Ein Fehler im Code", "Ein wiederholter Codeblock", "Ein Framework", "Eine Datei"],
                correctAnswer: 1
            ),
            QuestionModel(
                question: "Was ist eine View in SwiftUI?",
                answers: ["Ein Codeblock für Logik", "Eine visuelle Darstellung von UI", "Ein Netzwerkrequest", "Ein Fehlerhandler"],
                correctAnswer: 1
            ),
            QuestionModel(
                question: "Was macht 'State' in SwiftUI?",
                answers: ["Verbindet Views mit dem Internet", "Speichert UI-Zustand lokal", "Deklariert globale Variablen", "Führt Animationen aus"],
                correctAnswer: 1
            ),
            QuestionModel(
                question: "Was macht 'ObservableObject'?",
                answers: ["Speichert Daten extern", "Erlaubt anderen Views auf Änderungen zu reagieren", "Sendet Netzwerkdaten", "Zeichnet UI-Elemente"],
                correctAnswer: 1
            ),
            QuestionModel(
                question: "Wofür steht JSON?",
                answers: ["Java Syntax Object Notation", "JavaScript Object Notation", "Joint Standard Output Node", "Junction Session On Network"],
                correctAnswer: 1
            ),
            QuestionModel(
                question: "Was ist 'Xcode'?",
                answers: ["Ein Compiler", "Ein Webbrowser", "Ein Texteditor", "Eine Entwicklungsumgebung"],
                correctAnswer: 3
            ),
            QuestionModel(
                question: "Was macht 'Spacer()' in SwiftUI?",
                answers: ["Erzeugt eine Leiste", "Erstellt einen Rahmen", "Fügt flexible Abstände ein", "Positioniert Text"],
                correctAnswer: 2
            ),
            QuestionModel(
                question: "Was ist MVVM?",
                answers: ["Ein Programmiersprachenstandard", "Ein Architektur-Muster", "Ein Framework", "Ein Apple-Dienst"],
                correctAnswer: 1
            ),
            QuestionModel(
                question: "Was bedeutet 'App Storage'?",
                answers: ["Ein Speicherort für Bilder", "Lokale Datenspeicherung für einfache Werte", "Cloud-Datenspeicher", "Cache-Speicher"],
                correctAnswer: 1
            ),
            QuestionModel(
                question: "Was bedeutet 'nil' in Swift?",
                answers: ["Eine Fehlermeldung", "Ein leerer String", "Ein nicht vorhandener Wert", "Ein Unicodezeichen"],
                correctAnswer: 2
            ),
            QuestionModel(
                question: "Was macht ein 'ViewModel' in MVVM?",
                answers: ["Zeigt UI-Elemente an", "Verwaltet die Logik und Zustände für Views", "Speichert Frameworks", "Testet Views"],
                correctAnswer: 1
            ),
            QuestionModel(
                question: "Was ist ein 'Framework'?",
                answers: ["Ein Design-Konzept", "Eine App", "Eine wiederverwendbare Codebibliothek", "Ein Layout-Werkzeug"],
                correctAnswer: 2
            ),
            QuestionModel(
                question: "Was ist 'SwiftData'?",
                answers: ["Ein Grafikwerkzeug", "Ein Audioformat", "Ein Codeeditor", "Ein Speichersystem für lokale Daten"],
                correctAnswer: 3
            ),
            QuestionModel(
                question: "Was macht 'App' in '@main'?",
                answers: ["Deklariert eine Methode", "Legt die Hauptstruktur der App fest", "Startet den Simulator", "Erstellt einen Error"],
                correctAnswer: 1
            ),
            QuestionModel(
                question: "Was ist eine Klasse in Swift?",
                answers: ["Ein Werttyp", "Ein Referenztyp", "Ein Modifier", "Ein Framework"],
                correctAnswer: 1
            ),
            QuestionModel(
                question: "Was ist ein Struct?",
                answers: ["Ein Referenztyp", "Ein Werttyp", "Eine Ressource", "Ein Compiler"],
                correctAnswer: 1
            ),
            QuestionModel(
                question: "Was ist ein Enum?",
                answers: ["Ein Datentyp mit festen Fällen", "Ein Netzwerktool", "Ein UI-Element", "Ein Compiler"],
                correctAnswer: 0
            ),
            QuestionModel(
                question: "Was ist ein Dictionary?",
                answers: ["Eine Liste ohne Reihenfolge", "Schlüssel-Wert-Speicher", "Ein UI-Container", "Ein Compiler"],
                correctAnswer: 1
            ),
            QuestionModel(
                question: "Was ist ein Set?",
                answers: ["Eine Liste mit Duplikaten", "Eine ungeordnete Sammlung ohne Duplikate", "Ein Array", "Ein Editor"],
                correctAnswer: 1
            ),
            QuestionModel(
                question: "Was bedeutet 'mutating' bei Struct‑Funktionen?",
                answers: ["Die Funktion verändert Eigenschaften", "Die Funktion löscht Daten", "Die Funktion erzeugt Klassen", "Die Funktion erzeugt Views"],
                correctAnswer: 0
            ),
            QuestionModel(
                question: "Wozu dient das Schlüsselwort 'protocol'?",
                answers: ["Lege Anforderungen für Typen fest", "Erstelle einen Netzwerkrequest", "Wandle Daten um", "Zeichne UI‑Elemente"],
                correctAnswer: 0
            ),
            QuestionModel(
                question: "Was ist eine Abstraktion?",
                answers: ["Vereinfachung durch Fokus auf das Wesentliche", "Fehlerbehebung", "Datenlöschung", "Ein Compiler"],
                correctAnswer: 0
            ),
            QuestionModel(
                question: "Was ist ein Compiler?",
                answers: ["Ein UI‑Editor", "Ein Programm, das Code in Maschinencode übersetzt", "Ein Debugger", "Ein Browser"],
                correctAnswer: 1
            ),
            QuestionModel(
                question: "Was ist ein Algorithmus?",
                answers: ["Eine zufällige Berechnung", "Eine Folge von Schritten zur Problemlösung", "Ein Datentyp", "Ein Speicherformat"],
                correctAnswer: 1
            ),
            QuestionModel(
                question: "Was ist eine Rekursion?",
                answers: ["Eine Funktion ruft sich selbst auf", "Ein Netzwerkfehler", "Ein UI‑Bug", "Ein Compilerfehler"],
                correctAnswer: 0
            ),
            QuestionModel(
                question: "Was ist eine API‑Request?",
                answers: ["Eine Datenbank", "Eine Anfrage zum Abrufen von Daten aus anderen Systemen", "Ein UI‑Element", "Ein Debugger"],
                correctAnswer: 1
            ),
            QuestionModel(
                question: "Was ist HTTP?",
                answers: ["Ein Protokoll zur Datenübertragung", "Ein Compiler", "Ein Framework", "Ein App‑Store"],
                correctAnswer: 0
            ),
            QuestionModel(
                question: "Was bedeutet GET in HTTP?",
                answers: ["Daten senden", "Daten abrufen", "Daten löschen", "Daten speichern"],
                correctAnswer: 1
            ),
            QuestionModel(
                question: "Was bedeutet POST in HTTP?",
                answers: ["Daten abrufen", "Daten senden", "Daten löschen", "Daten speichern"],
                correctAnswer: 1
            ),
            QuestionModel(
                question: "Was ist ein JSON‑Decoder?",
                answers: ["Er codiert Bilder", "Wandelt JSON in Swift‑Modelle um", "Er verschlüsselt Daten", "Er verwandelt JSON in Bilder"],
                correctAnswer: 1
            ),
            QuestionModel(
                question: "Was ist eine ID?",
                answers: ["Ein Bild", "Ein Compiler", "Ein Dateiformat", "Ein eindeutiger Identifikator"],
                correctAnswer: 3
            ),
            QuestionModel(
                question: "Was ist ein Binding in SwiftUI?",
                answers: ["Ein Ein‑Wege‑Link", "Ein Zwei‑Wege‑Datenlink", "Ein Netzwerklink", "Eine Datenbank"],
                correctAnswer: 1
            ),
            QuestionModel(
                question: "Was ist ein Stack underflow?",
                answers: ["Zuviel Daten im Stack", "Zuwenig Daten im Stack", "Ein UI‑Fehler", "Ein Compilerstop"],
                correctAnswer: 1
            ),
            QuestionModel(
                question: "Was ist ein Bug?",
                answers: ["Ein Fehler im Code", "Ein Backup", "Ein Compiler", "Ein Layout"],
                correctAnswer: 0
            ),
            QuestionModel(
                question: "Was bedeutet 'asynchronous'?",
                answers: ["Wird nacheinander ausgeführt", "Wird parallel/unabhängig ausgeführt", "Ist ein Debugger", "Löscht Daten"],
                correctAnswer: 1
            ),
            QuestionModel(
                question: "Was macht DispatchQueue.main?",
                answers: ["Führt Code im Hauptthread aus", "Erstellt eine neue Klasse", "Speichert Views", "Löscht Variablen"],
                correctAnswer: 0
            ),
            QuestionModel(
                question: "Was ist ein Thread?",
                answers: ["Eine Speicheradresse", "Ein Ausführungsstrang", "Ein UI‑Element", "Ein Bild"],
                correctAnswer: 1
            ),
            QuestionModel(
                question: "Was ist ein Breakpoint?",
                answers: ["Ein Bewertungspunkte", "Debug‑Stoppstelle im Code", "Ein Kompilierfehler", "Ein API‑Key"],
                correctAnswer: 1
            ),
            QuestionModel(
                question: "Was bedeutet OOP?",
                answers: ["Objektorientierte Programmierung", "Original Operating Program", "Offline Open Package", "Ordered Output Parameter"],
                correctAnswer: 0
            ),
            QuestionModel(
                question: "Was bedeutet 'refactor'?",
                answers: ["Überarbeiten von Code ohne Funktionsänderung", "Löschen von Code", "API‑Call erstellen", "Kompilieren"],
                correctAnswer: 0
            ),
            QuestionModel(
                question: "Was ist ein Parameter?",
                answers: ["Ein Wert, der an eine Funktion übergeben wird", "Ein Fehler", "Ein UI‑Element", "Ein Ordner"],
                correctAnswer: 0
            ),
            QuestionModel(
                question: "Was ist ein Return‑Wert?",
                answers: ["Ein Zwischenspeicher", "Der Wert, den eine Funktion zurückgibt", "Ein Klassenname", "Ein API‑Key"],
                correctAnswer: 1
            ),
            QuestionModel(
                question: "Warum sind Structs oft besser als Classes?",
                answers: ["Sie haben Wertsemantik und sind leichter zu verstehen", "Sie sind langsamer", "Sie erlauben keine Funktionen", "Sie können keine Daten speichern"],
                correctAnswer: 0
            ),
            QuestionModel(
                question: "Was macht @main in Swift?",
                answers: ["Deklariert die Startstelle der App", "Startet eine API", "Erstellt eine Variable", "Importiert Daten"],
                correctAnswer: 0
            ),
            QuestionModel(
                question: "Was ist eine extension?",
                answers: ["Ein Fehler", "Ein UI‑Element", "Eine Erweiterung bestehender Typen", "Ein Netzwerkrequest"],
                correctAnswer: 2
            ),
            QuestionModel(
                question: "Was ist encapsulation?",
                answers: ["Verbergen interner Details", "Speichern von Daten", "Rendern von UI", "Daten löschen"],
                correctAnswer: 0
            )
        ]
    }
    
    func checkAnswer(for frage: QuestionModel) -> Bool {
        guard let selected = selectedAnswer else {
            return false
        }
        return selected == frage.correctAnswer
    }
}
