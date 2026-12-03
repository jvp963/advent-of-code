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

            // scan down and right to look for another tree
            for (int tr_row = row; tr_row < height; tr_row++) {
                for (int tr_column = column+1; tr_column < width; tr_column++) {
                    if (contents[tr_row][tr_column] != TREE_CHAR) {
                        continue;
                    }

                    // found a potential top right coordinate. Get pos relative to top left
                    int x_delta = tr_column - column;
                    int y_delta = tr_row - row;

                    // Check bottom left coordinate for a tree
                    int bl_row = row + x_delta;
                    int bl_column = column - y_delta;
                    if (bl_row < 0 || bl_row >= height || bl_column < 0 || bl_column > width || contents[bl_row][bl_column] != TREE_CHAR) {
                        // bottom left coordinate off grid or contains no tree
                        continue;
                    }

                    // Check bottom right coordintes for a tree
                    int br_row = tr_row + x_delta;
                    int br_column = tr_column - y_delta;
                    if (br_row < 0 || br_row >= height || br_column < 0 || br_column >= width || contents[br_row][br_column] != TREE_CHAR) {
                        // bottom left coordinate off grid or contains no tree
                        continue;
                    }

                    // WE HAVE A SQUARE
                    square_count++;
                }
            }
        }
    }
    printf("Found %d squares\n", square_count);
    return 0;
}
