#include "circular_buffer.h"
#define EXIT_SUCCESS 0
#define EXIT_FAILURE 1

struct circular_buffer {
    size_t capacity;
    size_t head;
    size_t insert;
    buffer_value_t *values;
};

circular_buffer_t *new_circular_buffer(size_t capacity) {
    circular_buffer_t *ret = malloc(sizeof(circular_buffer_t));
    ret->capacity = capacity;
    ret->head = 0;
    ret->insert = 0;
    ret->values = calloc(sizeof(buffer_value_t), capacity);
    clear_buffer(ret);
    return ret;
}

void delete_buffer(circular_buffer_t *buf) {
    free(buf->values);
    free(buf);
}

int16_t write(circular_buffer_t *buf, buffer_value_t val) {
    if (buf->capacity < 1 || buf->values[buf->insert] != -1) {
        errno = ENOBUFS;
        return EXIT_FAILURE;
    }
    buf->values[buf->insert] = val;
    if (++buf->insert == buf->capacity) buf->insert = 0;
    return EXIT_SUCCESS;
}

int16_t overwrite(circular_buffer_t *buf, buffer_value_t val) {
    if (buf->capacity < 1) {
        errno = ENOBUFS;
        return EXIT_FAILURE;
    }
    if (buf->values[buf->insert] != -1) {
        if (++buf->head == buf->capacity) buf->head = 0;
    }
    buf->values[buf->insert] = val;
    if (++buf->insert == buf->capacity) buf->insert = 0;
    return EXIT_SUCCESS;
}

int16_t read(circular_buffer_t *buf, buffer_value_t* out) {
    if (buf->capacity < 1 || buf->values[buf->head] == -1) {
        errno = ENODATA;
        return EXIT_FAILURE;
    }
    *out = buf->values[buf->head];
    buf->values[buf->head] = -1;
    if (++buf->head == buf->capacity) buf->head = 0;
    return EXIT_SUCCESS;
}

void clear_buffer(circular_buffer_t *buf) {
    for (size_t i = 0; i < buf->capacity; ++i) buf->values[i] = -1;
}