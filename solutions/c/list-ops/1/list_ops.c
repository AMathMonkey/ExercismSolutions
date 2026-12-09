#include "list_ops.h"

list_t *new_list(size_t length, list_element_t elements[]) {
    size_t size = length * sizeof(list_element_t);
    list_t *res = malloc(sizeof(list_t) + length * sizeof(list_element_t));
    res->length = length;
    memcpy(res->elements, elements, size);
    return res;
}

list_t *append_list(list_t *list1, list_t *list2) {
    size_t len1 = length_list(list1);
    size_t len2 = length_list(list2);
    list_t *res = malloc(sizeof(list_t) + (len1 + len2) * sizeof(list_element_t));
    memcpy(res->elements, list1->elements, len1 * sizeof(list_element_t));
    memcpy(res->elements + len1, list2->elements, len2 * sizeof(list_element_t));
    res->length = len1 + len2;
    return res;
}

list_t *filter_list(list_t *list, bool (*filter)(list_element_t)) {
    size_t len = length_list(list);
    list_t *res = malloc(sizeof(list_t) + len * sizeof(list_element_t));
    res->length = 0;
    for (size_t i = 0; i < list->length; ++i) {
        list_element_t elem = list->elements[i];
        if (filter(elem)) res->elements[res->length++] = elem;
    }
    return realloc(res, sizeof(list_t) + res->length * sizeof(list_element_t));
}

size_t length_list(list_t *list) {
    if (list == NULL) return 0;
    return list->length;
}

list_t *map_list(list_t *list, list_element_t (*map)(list_element_t)) {
    size_t len = length_list(list);
    list_t *res = malloc(sizeof(list_t) + len * sizeof(list_element_t));
    res->length = len;
    for (size_t i = 0; i < len; ++i) res->elements[i] = map(list->elements[i]);
    return res;
}

list_element_t foldl_list(list_t *list, list_element_t initial,
                          list_element_t (*foldl)(list_element_t,
                                                  list_element_t)) {
    size_t len = length_list(list);
    for (size_t i = 0; i < len; ++i) initial = foldl(initial, list->elements[i]);
    return initial;
}

list_element_t foldr_list(list_t *list, list_element_t initial,
                          list_element_t (*foldr)(list_element_t,
                                                  list_element_t)) {
    size_t len = length_list(list);
    for (size_t i = 0; i < len; ++i) initial = foldr(list->elements[len - 1 - i], initial);
    return initial;
}

list_t *reverse_list(list_t *list) {
    size_t len = length_list(list);
    list_t *res = malloc(sizeof(list_t) + len * sizeof(list_element_t));
    res->length = len;
    for (size_t i = 0; i < len; ++i) res->elements[i] = list->elements[len - 1 - i];
    return res;
}

void delete_list(list_t *list) {
    free(list);
}
