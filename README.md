# 1. Betragsfunktion

Schreiben Sie eine Funktion 'betrag' in NASM, die eine Zahl vom C-Wrapper bekommt und den Betrag der Zahl zurückgibt.
Verwende eine if-else-Anweisung.

$$ |x| = \begin{cases} x & \text{wenn } x \geq 0, \\-x & \text{wenn } x < 0. \end{cases} $$

# 2. Fakultät

Schreiben Sie eine 'fakultaet' in NASM, die eine Zahl von C-Wrapper bekommt und die Fakultät der Zahl zurückgibt.
Verwende eine for-Schleife. (Vielleicht hilft es dir, dir zuerst zu überlegen, wie diese Funktion in C, Python, Scala, ... aussehen würde)

$$ n! = n(n-1)(n-2)\cdots  1 $$

# 3. Collatz

Implementiere die Funktion 'collatz' in NASM, welche die Collatzfolge einer vom C-Wrapper übergebenen Zahl berechnet und **die Länge der Folge** zurück gibt.
Als Hilfe kannst du dich an dem Pseudocode unten orientieren.

$$ C(n) = \begin{cases} \frac{n}{2} & \text{wenn } n \text{ gerade ist}, \\ 3n + 1 & \text{wenn } n \text{ ungerade ist}.\end{cases} $$

### Pseudocode:
```C
collatz (n) {
    k = 0;
    while (n > 1) {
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
```