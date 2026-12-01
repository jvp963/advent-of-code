#include <limits.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "jvp-common.h"

struct part_record {
    struct part_record *next;
    int value;
    int count;
};


int main () {
    char **contents = read_file(stdin);
    struct part_record *all_seen = NULL;
    int line_count = 0;

    while (contents[line_count] != NULL) {
        // parse integer. Skip zero or strings that don't parse
        int value = atoi(contents[line_count]);
        if (value == 0) {
            line_count++;
            continue;
        }
        // locate previously seen count for this number
        struct part_record *found = NULL;
        struct part_record *last = NULL;
        struct part_record *pos = all_seen;
        while (pos != NULL) {
            if (pos->value == value) {
                found = pos;
                break;
            }
            last = pos;
            pos = pos->next;
        }
        if (found == NULL) {
            struct part_record *new_record = malloc(sizeof(struct part_record));
            new_record->next = NULL;
            new_record->value = value;
            new_record->count = 0;
            if (last == NULL) {
                all_seen = new_record;
            } else {
                last->next = new_record;
            }
            found = new_record;
        }
        found->count++;
        line_count++;
    }

    struct part_record *first_highest = NULL;
    struct part_record *second_highest = NULL;
    struct part_record *third_highest = NULL;
    struct part_record *first_lowest = NULL;
    struct part_record *second_lowest = NULL;
    struct part_record *third_lowest = NULL;

    printf("Done with %d lines\n", line_count);
    struct part_record *pos = all_seen;
    while (pos != NULL) {
        int first_highest_count = first_highest == NULL ? 0 : first_highest->count;
        int second_highest_count = second_highest == NULL ? 0 : second_highest->count;
        int third_highest_count = third_highest == NULL ? 0 : third_highest->count;
        int first_lowest_count = first_lowest == NULL ? INT_MAX : first_lowest->count;
        int second_lowest_count = second_lowest == NULL ? INT_MAX : second_lowest->count;
        int third_lowest_count = third_lowest == NULL ? INT_MAX : third_lowest->count;

        // find highest vals
        if (pos->count > first_highest_count) {
            third_highest = second_highest;
            second_highest = first_highest;
            first_highest = pos;
        } else if (pos->count > second_highest_count) {
            third_highest = second_highest;
            second_highest = pos;
        } else if (pos->count > third_highest_count) {
            third_highest = pos;
        }

        // find lowest vals
        if (pos->count < first_lowest_count) {
            third_lowest = second_lowest;
            second_lowest = first_lowest;
            first_lowest = pos;
        } else if (pos->count < second_lowest_count) {
            third_lowest = second_lowest;
            second_lowest = pos;
        } else if (pos->count < third_lowest_count) {
            third_lowest = pos;
        }
        pos = pos->next;
    }

    printf("Top 3 values: %d (%d times), %d (%d times), and %d (%d times).\n",
           first_highest->value, first_highest->count,
           second_highest->value, second_highest->count,
           third_highest->value, third_highest->count);
    printf("Product = %d\n", first_highest->value * second_highest->value * third_highest->value);
    printf("\n");
    printf("Bottom 3 values: %d (%d times), %d (%d times), and %d (%d times).\n",
           first_lowest->value, first_lowest->count,
           second_lowest->value, second_lowest->count,
           third_lowest->value, third_lowest->count);
    printf("Product = %d\n", first_lowest->value * second_lowest->value * third_lowest->value);
    return 0;
}


