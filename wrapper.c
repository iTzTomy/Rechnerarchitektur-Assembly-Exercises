#include <inttypes.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

extern int64_t addition(int64_t base, int64_t height);

int main(int argc, char *argv[])
{
	if (argc != 3) {
		fprintf(stderr, "Provide exactly two arguments!\n");
		exit(1);
	}

	int64_t value_one = atoi(argv[1]);
	int64_t value_two = atoi(argv[2]);
	int64_t result = addition(value_one, value_two);
	printf("addition(%" PRId64 ", %" PRId64 ") = %" PRId64 "\n", value_one,
	       value_two, result);
}
