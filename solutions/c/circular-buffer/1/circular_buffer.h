#include <stdint.h>
#include <stddef.h>
#include <stdlib.h>
#include <errno.h>

#ifndef CIRCULAR_BUFFER_H
#define CIRCULAR_BUFFER_H

typedef int buffer_value_t;
typedef struct circular_buffer circular_buffer_t;

circular_buffer_t *new_circular_buffer(size_t);
void delete_buffer(circular_buffer_t *);
int16_t write(circular_buffer_t *, buffer_value_t);
int16_t overwrite(circular_buffer_t *, buffer_value_t);
int16_t read(circular_buffer_t *, buffer_value_t *);
void clear_buffer(circular_buffer_t *);

#endif
