#1/usr/bin/perl

use strict;
use warnings;

# read input
my @coords = ( );
while (<>) {
	chomp;
	push @coords, [ split(/,/, $_) ];
}

my @largest = ( );
my $largest_area = 0;
foreach my $index_a (0..$#coords) {
	foreach my $index_b (0..$#coords) {
		my $delta_x = abs(@{$coords[$index_a]}[0] - @{$coords[$index_b]}[0]) + 1;
		my $delta_y = abs(@{$coords[$index_a]}[1] - @{$coords[$index_b]}[1]) + 1;
		my $area = $delta_x * $delta_y;
		if ($area > $largest_area) {
			@largest = ($index_a, $index_b);
			$largest_area = $area;
		}
	}
}

print "Largest possible area is $largest_area\n";