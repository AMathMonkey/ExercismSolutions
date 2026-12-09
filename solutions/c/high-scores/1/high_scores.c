#include "high_scores.h"

static int compare_ints(const void *a, const void *b) {
    int32_t a_int = *(const int32_t *) a;
    int32_t b_int = *(const int32_t *) b;
    return (a_int > b_int) - (b_int > a_int);
}

int32_t latest(const int32_t *scores, size_t scores_len) {
    return scores[scores_len - 1];
}

int32_t personal_best(const int32_t *scores, size_t scores_len) {
    int32_t max = scores[0];
    for (size_t i = 1; i < scores_len; ++i) {
        int32_t s = scores[i];
        if (s > max) max = s;
    }
    return max;
}

size_t personal_top_three(const int32_t *scores, size_t scores_len,
                          int32_t *output) {
    int32_t sorted[scores_len];
    memcpy(sorted, scores, scores_len * sizeof(int32_t));
    qsort(sorted, scores_len, sizeof(int32_t), &compare_ints);
    size_t res_len = 0;
    for (size_t i = 0; i < 3 && i < scores_len; ++i) {
        output[i] = sorted[scores_len - 1 - i];
        ++res_len;
    }
    return res_len;
}
