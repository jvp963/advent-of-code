#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "jvp-common.h"


int main () {
    static char TREE_CHAR = '#';

    // read input and determine dimensions
    char **contents = read_file(stdin);
    int width = 0;
    int height = 0;
    while (contents[height] != NULL) {
        width = strlen(contents[height]);
        height++;
    }

    // scan through the lines. If we find a tree, look for any
    // potential squares formed by using that tree's location
    // as the top left coordinate (Note: don't need to look at
    // the right column or bottom row, since there is no space
    // left to form a square with those as the top left coordinates)
    int square_count = 0;
    for (int row = 0; row < height - 1; row++) {
        for (int column = 0; column < width - 1; column++) {
            if (contents[row][column] != TREE_CHAR) {
                continue;
            }

            // potential square: (row, column) as top left coordianate

            // scan right to look for another tree
            for (int right_column = column+1; right_column < width; right_column++) {
                if (contents[row][right_column] != TREE_CHAR) {
                    continue;
                }
                // found a tree to the right. Now check if there are trees
                // at corresponding locations for bottom left and bottom right
                // vertices
                int side_length = right_column - column;
                int bottom_row = row + side_length;
                if (bottom_row >= height) {
                    // not enough space below to form a square
                    continue;
                }

                if (contents[bottom_row][column] != TREE_CHAR) {
                    // no tree at bottom left coords
                    continue;
                }
                if (contents[bottom_row][right_column] != TREE_CHAR) {
                    // no tree at bottom right coords
                    continue;
                }

                // WE HAVE A SQUARE
                square_count++;
            }
        }
    }
    printf("Found %d squares\n", square_count);
    return 0;
}


