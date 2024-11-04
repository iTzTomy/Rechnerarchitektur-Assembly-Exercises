#include <stdio.h>

// Declaration of the NASM function
extern long betrag(long x);

int main() {
    long number;

    printf("Geben Sie eine Zahl ein: ");
    scanf("%ld", &number);

    long result = betrag(number);
    printf("Der Betrag von %ld ist %ld\n", number, result);

    return 0;
}

