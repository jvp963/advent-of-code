#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "jvp-common.h"


int main () {
    int position[255];
    int max_position = 6;
    position['r'] = 0;
    position['o'] = 1;
    position['y'] = 2;
    position['g'] = 3;
    position['b'] = 4;
    position['v'] = 5;

    char **contents = read_file(stdin);
    char *instructions = contents[0];
    if (instructions == NULL) {
        fprintf(stderr, "No instructions found!\n");
        return 1;
    }

    size_t i;
    int current_pos = 0;
    int travel_distance = 0;
    int new_pos = 0;
    for (i = 0; i < strlen(instructions); i++) {
        new_pos = position[(int)instructions[i]];
        if (new_pos == current_pos) {
            travel_distance += max_position;
        } else if (new_pos < current_pos) {
            travel_distance += max_position - current_pos + new_pos;
        } else {
            travel_distance += new_pos - current_pos;
        }
        current_pos = new_pos;
    }

    printf("Travel distance = %d\n", travel_distance);
    return 0;
}


