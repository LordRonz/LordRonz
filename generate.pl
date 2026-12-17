#!/usr/bin/perl -w
use v5.14;

my $path = __FILE__ =~ s{[^/\\]+$}{README.md}r;
open my $file, '+<:raw', $path or die "$path: $!";
my $contents = do { local $/; <$file> };
defined $contents or die "Read $path: $!";

# Only rewrite the suffix starting at the first timestamp.
$contents =~ /^Updated: /m or exit 0;
my $offset = $-[0];
my $tail = substr $contents, $offset;

my ($sec, $min, $hour, $day, $month, $year) = gmtime;
my $timestamp = sprintf '%02d/%02d/%04d %02d:%02d:%02d',
    $day, $month + 1, $year + 1900, $hour, $min, $sec;

my $updated = $tail =~ s/^Updated: [^\r\n]*/Updated: $timestamp/gmr;
exit 0 if $updated eq $tail;

seek $file, $offset, 0 or die "Seek $path: $!";
print {$file} $updated or die "Write $path: $!";
if (length $updated < length $tail) {
    truncate $file, $offset + length $updated or die "Truncate $path: $!";
}
close $file or die "Close $path: $!";
