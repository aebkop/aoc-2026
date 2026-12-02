use strict;
use warnings;

my $filename = 'input.txt';

open(my $fh, '<:encoding(UTF-8)', $filename)
    or die "Could not open '$filename': $!";

my %counts;

while (my $line = <$fh>) {
    chomp $line;          
    $counts{$line}++;
}

my @sorted = sort { $counts{$b} <=> $counts{$a} } keys %counts;
my @top3   = @sorted[0,1,2];
my @bottom3 = @sorted[-3 .. -1];


my $key_product = 1;
$key_product *= $_ for @top3;

my $day_2_product = 1;
$day_2_product *= $_ for @bottom3; 

print "$key_product\n";

print "$day_2_product\n";

close($fh);