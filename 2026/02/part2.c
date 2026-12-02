#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "jvp-common.h"


int main () {
    int max_position = 6;
    int distance_to[255][255];
    char char_at[] = { 'r', 'o', 'y', 'g', 'b', 'v'};
    char_at[0] = 'r';
    char_at[1] = 'o';
    char_at[2] = 'y';
    char_at[3] = 'g';
    char_at[4] = 'b';
    char_at[5] = 'v';

    // populate distance_to for all combinations of start and end positions
    for (int i = 0; i < max_position; i++) {
        for (int j = 0; j < max_position; j++) {
            int distance = 0;
            if (j == i) {
                distance = max_position;
            } else if (j < i) {
                distance = max_position - i + j;
            } else {
                distance = j - i;
            }
            distance_to[(int)char_at[i]][(int)char_at[j]] = distance;
        }
    }
    
    // read instructions
    char **contents = read_file(stdin);
    char *instructions = contents[0];
    if (instructions == NULL) {
        fprintf(stderr, "No instructions found!\n");
        return 1;
    }

    // loop through instructions
    int travel_distance = 0;
    char current_pos = 'r';
    for (int i = 0; i < (int) strlen(instructions); i++) {
        // find the location of the remaining instruction that represents the greatest travel distance
        int max_distance = 0;
        int max_at = 0;
        for (int j = i; j < (int) strlen(instructions); j++) {
            int distance = distance_to[(int) current_pos][(int) instructions[j]];
            if (distance > max_distance) {
                max_distance = distance;
                max_at = j;
                if (distance == max_position) {
                    break;
                }
            }
        }

        // swap the characters
        char max_char = instructions[max_at];
        instructions[max_at] = instructions[i];
        instructions[i] = max_char;

        // add the distance traveled for this step
        travel_distance += max_distance;

        // reset for next iteration
        current_pos = instructions[i];
    }
    printf("%s\n", instructions);

    printf("Travel distance = %d\n", travel_distance);
    return 0;
}


