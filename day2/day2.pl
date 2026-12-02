use strict;
use warnings;
use feature 'say';

my $filename = @ARGV ? 'example.txt' : 'input.txt';

open(my $fh, '<:encoding(UTF-8)', $filename)
    or die "Could not open '$filename': $!";

my ($part1, $part2) = (0, 0);

my $order     = "roygbv";
my $len       = length($order);
my $dist      = 0;
my $cur_index = 0;
my %counts;
my $prgrm_length = 0;

while (my $line = <$fh>) {
    chomp $line;
    next if $line eq '';

    for my $char (split //, $line) {
        my $target = index($order, $char);
        $dist += ($target - $cur_index) % $len || $len;
        $cur_index = $target;
        $counts{$char}++;
        $prgrm_length++;
    }
}
close($fh);


$cur_index = 0;

#Part 2
while ($prgrm_length > 0) {
    for my $step (reverse 1 .. $len) { 
        my $target = ($cur_index + $step) % $len;
        my $char   = substr($order, $target, 1);

        if ($counts{$char}) {
            $part2 += $step;
            $counts{$char}--;
            $cur_index = $target;
            last; 
        }
    }
    $prgrm_length--;
}



$part1 = $dist;

say "Final index: $cur_index";
say "Part 1: $part1";
say "Part 2: $part2";