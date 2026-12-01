#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "jvp-common.h"

char ** read_file(FILE *file) {
    char buffer[MAX_LINE_LENGTH];
    int line_count = 0;
    int capacity = 0;
    char **lines = NULL;
    while (fgets(buffer, MAX_LINE_LENGTH, stdin) != NULL) {
        if (strchr(buffer, '\n') == NULL && !feof(file)) {
            fprintf(stderr, "ERROR: line %d too long (max line length  %d)\n", line_count+1, MAX_LINE_LENGTH);
            exit(-1);
        }
        buffer[strcspn(buffer, "\r\n")] = '\0';

        if (line_count == capacity) {
            capacity = (capacity == 0) ? 16 : capacity * 2;
            char **temp = realloc(lines, capacity * sizeof(char *));
            if (!temp) break;
            lines = temp;
        }

        lines[line_count] = malloc(strlen(buffer) + 1);
        if (lines[line_count]) {
            strcpy(lines[line_count], buffer);
            line_count++;
        } else {
            fprintf(stderr, "out of memory!\n");
            exit(-1);
        }
    }

    // add null terminator value
    if (line_count == capacity) {
        capacity++;
        char **temp = realloc(lines, capacity * sizeof(char *));
        if (!temp) {
            fprintf(stderr, "out of memory!\n");
            exit(-1);
        }
        lines = temp;
        lines[line_count] = NULL;
    }
    return lines;
}
