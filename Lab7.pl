#!/usr/bin/perl
use strict;
use warnings;

my ($file, $nth) = @ARGV;

open my $fh, '<', $file;
my $line_num = 0;

while (my $line = <$fh>) {
    $line_num++;
    if ($line_num == $nth) {
        print $line;
        close $fh;
        exit 0;
    }
}

close $fh;
