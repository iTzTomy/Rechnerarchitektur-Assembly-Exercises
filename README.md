# Erste Schritte mit NASM

## Aufgabenstellung:

Implementieren Sie eine einfache Additionsfunktion in NASM (Netwide Assembler), die zwei Ganzzahlen addiert. Die Funktion soll der folgenden Konvention zur Übergabe der Funktionsparameter und der Rückgabe folgen:

1. **Funktionsparameter**:
   - Der erste Parameter (die erste Zahl) wird im Register `rdi` übergeben.
   - Der zweite Parameter (die zweite Zahl) wird im Register `rsi` übergeben.

2. **Rückgabewert**:
   - Das Ergebnis der Addition (Summe der beiden Zahlen) soll im Register `rax` zurückgegeben werden.

## Hinweise:
- Verwenden Sie die angegebene C-Datei `wrapper.c`, welche die Funktion `addition` aufruft. Diese Funktion müssen Sie in NASM implementieren.
- Beachten Sie, dass die beiden Ganzzahlen als Kommandozeilenparameter an das Programm übergeben werden und die Funktion `addition` das Ergebnis der Addition der beiden Zahlen zurückgibt.
- Ihre Implementierung in NASM muss also die Addition der beiden in `rdi` und `rsi` übergebenen Werte durchführen und das Ergebnis in `rax` speichern.

## Schritte:
1. Implementieren Sie die `addition`-Funktion in NASM.
2. Stellen Sie sicher, dass Ihre Funktion den oben beschriebenen Konventionen folgt.
3. Testen Sie das Programm, indem Sie die C-Datei kompilieren und Ihren NASM-Code einbinden. Die Ausgabe sollte die korrekte Summe der beiden Kommandozeilenparameter anzeigen.