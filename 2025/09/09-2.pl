#1/usr/bin/perl

use strict;
use warnings;
use Data::Dumper;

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

# mark horizontal and vertical lines of red tiles
my %horizontal_lines = ( );
my %vertical_lines = ( );
foreach my $index_a (0..$#coords) {
	my $a_x = @{$coords[$index_a]}[0];
	my $a_y = @{$coords[$index_a]}[1];
	foreach my $index_b (0..$#coords) {
		next if $index_a == $index_b;
		my $b_x = @{$coords[$index_b]}[0];
		my $b_y = @{$coords[$index_b]}[1];

		if ($a_y == $b_y) {
			# horizontal line
			my $x1 = $a_x < $b_x ?$a_x : $b_x;
			my $x2 = $a_x < $b_x ?$b_x : $a_x;
			foreach ($x1..$x2) {
				$horizontal_lines{$a_y}{$_} = 1;
			}
		}
		if ($a_x == $b_x) {
			# vertical line
			my $y1 = $a_y < $b_y ?$a_y : $b_y;
			my $y2 = $a_y < $b_y ?$b_y : $a_y;
			foreach ($y1..$y2) {
				$vertical_lines{$a_x}{$_} = 1;
			}
		}
	}
}

#print Dumper { %horizontal_lines };

my @largest = ( );
my $largest_area = 0;
my %checked = ( );
foreach my $index_a (0..$#coords) {
	my $a_x = @{$coords[$index_a]}[0];
	my $a_y = @{$coords[$index_a]}[1];
	foreach my $index_b (0..$#coords) {
		next if $index_a == $index_b;
		my $b_x = @{$coords[$index_b]}[0];
		my $b_y = @{$coords[$index_b]}[1];

		my $x1 = $a_x < $b_x ?$a_x : $b_x;
		my $x2 = $a_x < $b_x ?$b_x : $a_x;
		my $y1 = $a_y < $b_y ?$a_y : $b_y;
		my $y2 = $a_y < $b_y ?$b_y : $a_y;
		my $check_string = join("-", $x1, $y1, $x2, $y2);
		next if $checked{$check_string};
		$checked{$check_string} = 1;


		my $size_x = $x2 - $x1 + 1;
		my $size_y = $y2 - $y1 + 1;
		my $area = $size_x * $size_y;
		if ($area > $largest_area) {
			print "Checking ($x1,$y1) and ($x2,$y2) - Area $area\n";

			# check for containment along top border
			my $bounded = 1;
			foreach my $x_check ($x1 .. $x2) {
				# look for horizontal lines below y2
				my $found_bottom = 0;
				foreach my $y (sort {$a <=> $b} keys %horizontal_lines) {
					next unless $y >= $y2;
					if (exists $horizontal_lines{$y}{$x_check}) {
						$found_bottom = 1;
					}
				}
				# look for vertical lines at x containing all y values
				my $found_all = 1;
				if (exists $vertical_lines{$x_check}) {
					foreach my $y ($y1 .. $y2) {
						$found_all = 0 unless $vertical_lines{$x_check}{$y};
					}
				}
				unless ($found_bottom || $found_all) {
					$bounded = 0;
					last;
				}
			}
			next unless $bounded;
			#print "Bottom bounded: $bounded\n";

			# check for containment along bottom border
			$bounded = 1;
			foreach my $x_check ($x1 .. $x2) {
				# look for horizontal lines above y1
				my $found_top = 0;
				foreach my $y (sort {$b <=> $a} keys %horizontal_lines) {
					next unless $y <= $y1;
					if (exists $horizontal_lines{$y}{$x_check}) {
						$found_top = 1;
					}
				}
				# look for vertical lines at x containing all y values
				my $found_all = 1;
				if (exists $vertical_lines{$x_check}) {
					foreach my $y ($y1 .. $y2) {
						$found_all = 0 unless $vertical_lines{$x_check}{$y};
					}
				}
				unless ($found_top || $found_all) {
					$bounded = 0;
					last;
				}
			}
			#print "Top bounded: $bounded\n";
			next unless $bounded;

			# check for containment along left border
			# check for containment along right border

			print "GOOD with area $area\n";
			@largest = ($index_a, $index_b);
			$largest_area = $area;
		}
	}
}

print "Largest possible area is $largest_area\n";