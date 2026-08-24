#1/usr/bin/perl

use strict;
use warnings;

# read input
my @coords = ( );
my $max_x = 0;
my $max_y = 0;
my @grid = ( );
while (<>) {
	chomp;
	my($x, $y) = split(/,/, $_);
	$max_x = $x if $x > $max_x;
	$max_y = $y if $y > $max_y;
	push @coords, [ $x, $y ];
}

# create the grid
print "0.5 ($max_x, $max_y\n";
foreach my $x (0 .. $max_x) {
	push @{$grid[$x]}, ( );
	foreach my $y (0 .. $max_y) {
		$grid[$x][$y] = ".";
	}
}

# mark the red tiles
print "1\n";
foreach (@coords) {
	my($x, $y) = @{$_};
	$grid[$x][$y] = "#";
}

# mark the green tiles - borders
print "2\n";
foreach my $x (0 .. $max_x) {
	foreach my $y (0 .. $max_y) {
		if ($grid[$x][$y] eq "#") {
			# look right
			if ($x < $max_x) {
				my $found_right = undef;
				foreach my $x_test ($x+1 .. $max_x) {
					if ($grid[$x_test][$y] eq "#") {
						$found_right = $x_test;
					}
				}
				if ($found_right) {
					foreach ($x .. $found_right) {
						$grid[$_][$y] = 'X' if $grid[$_][$y] eq ".";
					}
				}
			}
			
			# look down
			if ($y < $max_y) {
				my $found_down = undef;
				foreach my $y_test ($y+1 .. $max_y) {
					if ($grid[$x][$y_test] eq "#") {
						$found_down = $y_test;
					}
				}
				if ($found_down) {
					foreach ($y .. $found_down) {
						$grid[$x][$_] = 'X' if $grid[$x][$_] eq ".";
					}
				}
			}
		}
	}
}

# mark the green tiles - interiors
print "3\n";
foreach my $x (1 .. $max_x - 1) {
	foreach my $y (1 .. $max_y - 1) {
		if ($grid[$x][$y] eq ".") {
			# check left for enclosing tiles
			my $test_x = $x - 1;
			my $found_marker = 0;
			while ($test_x >= 0) {
				if ($grid[$test_x][$y] eq 'X' || $grid[$test_x][$y] eq '#') {
					$found_marker = 1;
					last;
				}
				$test_x--;
			}
			next unless $found_marker;

			# check right for enclosing tiles
			$test_x = $x + 1;
			$found_marker = 0;
			while ($test_x <= $max_x) {
				if ($grid[$test_x][$y] eq 'X' || $grid[$test_x][$y] eq '#') {
					$found_marker = 1;
				}
				$test_x++;
			}
			next unless $found_marker;

			# check up for enclosing tiles
			my $test_y = $y - 1;
			$found_marker = 0;
			while ($test_y >= 0) {
				if ($grid[$x][$test_y] eq 'X' || $grid[$x][$test_y] eq '#') {
					$found_marker = 1;
					last;
				}
				$test_y--;
			}
			next unless $found_marker;

			# check down for enclosing tiles
			$test_y = $y + 1;
			$found_marker = 0;
			while ($test_y <= $max_y) {
				if ($grid[$x][$test_y] eq 'X' || $grid[$x][$test_y] eq '#') {
					$found_marker = 1;
				}
				$test_y++;
			}
			next unless $found_marker;

			# passed all tests, this tile is enclosed - make green
			$grid[$x][$y] = "X";
		}
	}
}

#foreach my $y (0 .. $max_y) {
	#foreach my $x (0 .. $max_x) {
		#print $grid[$x][$y];
	#}
	#print "\n";
#}

my @largest = ( );
my $largest_area = 0;
foreach my $index_a (0..$#coords) {
	foreach my $index_b (0..$#coords) {
		my $delta_x = abs(@{$coords[$index_a]}[0] - @{$coords[$index_b]}[0]) + 1;
		my $delta_y = abs(@{$coords[$index_a]}[1] - @{$coords[$index_b]}[1]) + 1;
		next if $delta_x == 0 && $delta_y == 0;
		my $area = $delta_x * $delta_y;
		if ($area > $largest_area) {
			## check tiles inside this rectangle to see if they are all red or green
			my $x_first = @{$coords[$index_a]}[0];
			my $x_second = @{$coords[$index_b]}[0];
			if ($x_first > $x_second) {
				my $x_temp = $x_first;
				$x_first = $x_second;
				$x_second = $x_temp;
			}
			my $y_first = @{$coords[$index_a]}[1];
			my $y_second = @{$coords[$index_b]}[1];
			if ($y_first > $y_second) {
				my $y_temp = $y_first;
				$y_first = $y_second;
				$y_second = $y_temp;
			}
			my $all_red_or_green = 1;
			#print "Checking ($x_first,$y_first), ($x_second,$y_second) - area $area\n";
			foreach my $x_test ($x_first .. $x_second) {
				foreach my $y_test ($y_first .. $y_second) {
					if ($grid[$x_test][$y_test] eq ".") {
						$all_red_or_green = 0;
						last;
					}
				}
				last unless $all_red_or_green;
			}
			if ($all_red_or_green) {
				#print "GOOD with area $area\n";
				@largest = ($index_a, $index_b);
				$largest_area = $area;
			}
		}
	}
}

print "Largest possible area is $largest_area\n";