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
- Datei- und Funktionsnamen müssen eingehalten werden!

## Schritte:
1. Implementieren Sie die `addition`-Funktion in NASM.
2. Stellen Sie sicher, dass Ihre Funktion den oben beschriebenen Konventionen folgt.
3. Testen Sie das Programm, indem Sie die C-Datei kompilieren und Ihren NASM-Code einbinden. Die Ausgabe sollte die korrekte Summe der beiden Kommandozeilenparameter anzeigen.

## Beispiel:
Für die Kommandozeileneingabe:

```bash
./addition 5 7
```

soll das Programm die folgende Ausgabe produzieren:
```bash
addition(5, 7) = 12
```

## Kompilierung und Verlinkung der NASM- und C-Dateien

Um die NASM-Datei mit dem C-Wrapper zu kombinieren, gehen Sie wie folgt vor:

### 1. NASM-Datei kompilieren

Die NASM-Datei (`addition.asm`) muss zuerst in ein Objektfile kompiliert werden, damit sie später mit dem C-Wrapper verlinkt werden kann. Verwenden Sie dazu den `nasm`-Assembler mit der Option `-f elf64`, um das ELF64-Format für 64-Bit-Code zu erzeugen.

```bash
nasm -f elf64 -o addition.o addition.asm
```

- **`nasm`**: Der Befehl für den Netwide Assembler.
- **`-f elf64`**: Gibt an, dass wir ein 64-Bit-ELF-Objektformat erzeugen wollen (für Linux).
- **`-o addition.o`**: Der Name der Ausgabedatei (Objektdatei).
- **`addition.asm`**: Der Name der Assembler-Quellcodedatei.

Nach diesem Schritt erhalten Sie eine Objektdatei `addition.o`.

### 2. C-Wrapper kompilieren und mit NASM-Objektdatei verlinken

Jetzt muss der C-Wrapper (`wrapper.c`) mit der erzeugten NASM-Objektdatei (`addition.o`) kompiliert und verlinkt werden. Verwenden Sie dazu `gcc`:
```bash
gcc -o addition wrapper.c addition.o
```
- **`gcc`**: Der GNU C Compiler, der sowohl das Kompilieren als auch das Verlinken übernimmt.
- **`-o addition`**: Gibt den Namen des erzeugten ausführbaren Programms an (in diesem Fall `addition`).
- **`wrapper.c`**: Der Name der C-Quellcodedatei.
- **`addition.o`**: Die NASM-Objektdatei, die mit dem C-Wrapper verlinkt wird.

Dieser Schritt erzeugt die ausführbare Datei `addition`, die sowohl die C- als auch die NASM-Komponenten enthält.

### 3. Programm ausführen

Das fertig erstellte Programm kann nun ausgeführt werden. Die beiden Kommandozeilenparameter werden an das Programm übergeben:

```bash
./addition 5 7
```
Die Ausgabe sollte wie folgt aussehen:
```bash
addition(5, 7) = 12
```

## Zusatzaufgabe Triangle

Erstellen sie eine neue Datei `triangle.asm` (Dateiname muss eingehalten werden). Implementieren sie hier eine weitere Funktion `triangle`, welche den Flächeninhalt eines Dreiecks bestimmt. 

Flächeninhalt = a * b / 2

```bash
./triangle 5 6
```
Die Ausgabe sollte wie folgt aussehen:
```bash
triangle(5, 6) = 15
```

1. **Funktionsparameter**:
   - Die Parameter werden wieder in `rdi`
   - und `rsi` übergeben.

2. **Rückgabewert**:
   - Das Ergebnis wird in `rax` erwartet.
  
## Hinweise:

- Verwenden sie diesmal den `tri_wrapper.c` Wrapper.
- Die Kommandos zum Kompilieren müssen ebenfalls entsprechend angepasst werden.
- Die GitLab Test werden nur ausgeführt, wenn Änderungen an der `triangle.asm` Datei gemacht wurden.
## Extra Challange

Können sie die Triangle Aufgabe ohne der `div` Instruktion implementieren? (Es sind weiterhin nur Ganzezahlen erlaubt)

