#!/usr/bin/perl
use strict;
use warnings;

# Regular expression to match email addresses
my $email_regex = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b/;

# Sample text to search for emails
my $text = 'Contact us at support@example.com or sales@company.org. You can also reach john.doe+newsletter@gmail.com for more information.';

# Find all email addresses in the text
my @emails = $text =~ /$email_regex/g;

print "Found " . scalar(@emails) . " email address(es):\n";
foreach my $email (@emails) {
    print "- $email\n";
}

# If you want to search in a file instead, uncomment the following code:
# open(my $fh, '<', 'input.txt') or die "Could not open file 'input.txt': $!";
# my $content = do { local $/; <$fh> };
# close($fh);
# my @file_emails = $content =~ /$email_regex/g;
# print "Emails found in file: " . join(", ", @file_emails) . "\n";