#ifndef ROTATIONAL_CIPHER_H
#define ROTATIONAL_CIPHER_H

#include <stddef.h>
#include <stdlib.h>
#include <stdbool.h>
#include <string.h>

char *rotate(const char *text, int shift_key);

#endif
