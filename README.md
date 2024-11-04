Hello, world!
Vorraussetzungen: Sie sollten die Lessons im Whiteboard zu den Themen "Einführung Assembly" und "System Calls in Assembler" absolviert haben.

Aufgabenstellung
Schreiben Sie ein eigenständig Funktionsfähiges NASM x86-64 Hello, world! Programm. Als output sollte Hello, world! als String, beendet durch einen Zeilenumbruch, ausgegeben werden.
Die Ausgabe soll durch einen std System out syscall in der Konsole umgesetzt werden. Nutzen Sie den Syscall Table, sowie die ASCII tables im Internet.



# 1. Betragsfunktion

Schreiben Sie eine Funktion 'betrag' in NASM, die eine Zahl vom C-Wrapper bekommt und den Betrag der Zahl zurückgibt.
Verwende eine if-else-Anweisung.

# 2. Fakultät

Schreiben Sie eine 'fakultaet' in NASM, die eine Zahl von C-Wrapper bekommt und die Fakultät der Zahl zurückgibt.
Verwende eine for-Schleife. (Vielleicht hilft es dir, dir zuerst zu überlegen, wie diese Funktion in C, Python, Scala, ... aussehen würde)

# 3. Collatz

Implementiere die Funktion 'collatz' in NASM, welche die Collatzfolge einer vom C-Wrapper übergebenen Zahl berechnet und die Länge der Folge zurück gibt.

### Pseudocode:
´´´C
collatz ( n ) {
    k = 0;
    while ( n > 1) {
    if (n % 2 == 0) { // n is even
        n = n / 2;
    } else { // n i odd
        n = n * 3;
        n = n + 1;
    }
        k = k + 1;
    }
    return k ;
}

´´´