#!/usr/bin/perl

use strict;
use warnings;

# read input
my @configs = ( );
my @switches = ( );
while (<>) {
	chomp;
	next unless /^\[(.*)\] (\(.*\)) \{(.*)\}$/;
	push @configs, [ split(/,/, $3) ];
	my $switch_list = $2;
	my @this_line_switches = ( );
	#print "$switch_list\n";
	while ($switch_list =~ s/^\s*\((.*?)\)//) {
		#print "$switch_list (Extracted $1)\n";
		push @this_line_switches, [ split(/,/, $1) ];
	}
	push @switches, [ @this_line_switches ];
	#last;
}

sub press_button {
	my $state = shift;
	my $switch = shift;

	foreach my $position (@{$switch}) {
		@{$state}[$position]++;
	}
}

sub try {
	my $attempts = shift;
	my $final = shift;
	my $previous = shift;
	my $state = shift;
	my $switches = shift;

	if ($attempts == 0) {
		return undef;
	}

	foreach my $switch (@{$switches}) {
		my $test = [ @{$state} ];
		press_button($test, $switch);
		#print " - PRESS (" . join(",", @{$switch}) . ") yields " . join(",", @{$test}) . "\n";
		#print " - against " . join(",", @{$final}) . "\n";
		my $sequence = [ @{$previous}, $switch ];
		if (join(",", @{$test}) eq join(",", @{$final})) {
			return $sequence;
		} else {
			foreach (0..$#{$test}) {
				if (@{$test}[$_] >= @{$final}[$_]) {
					#print "TOO HIGH\n";
					return undef;
				}
			}
			my $result = try($attempts - 1, $final, $sequence, $test, $switches);
			return $result if $result;
		}
	}
	#print "\n";
	return undef;
}


my $total_presses = 0;
foreach my $index (0..$#configs) {
	#print "Config: ", join("", @{$configs[$index]}), "\n";
	#print "Switches:\n";
	#foreach my $switch (@{$switches[$index]}) {
		#print " - (" . join(",", @{$switch}) . ")\n";
	#}

	my $result = undef;
	my $tries = 0;
	while (!$result) {
		$tries++;
		print "--TRYING $tries TRIES ----------\n";
		my $starter = [ ];
		foreach (0..$#{$configs[$index]}) {
			push @{$starter}, 0;
		}
		$result = try($tries, $configs[$index], [ ], $starter, $switches[$index]);
		#last if $tries == 2;
	}
	$total_presses += $tries;
	print "After $tries tries, found sequence\n";
	#foreach my $switch (@{$result}) {
		#print " - (" . join(",", @{$switch}) . ")\n";
	#}
}

print "Grand total of $total_presses button presses\n";