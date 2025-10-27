#!/usr/bin/perl
use strict;
use warnings;

# Regular expression to match email addresses
my $email_regex = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b/;

# Sample text to search for emails (you can replace this with reading from a file)
my $text = 'Contact us at support@example.com or sales@company.org. You can also reach admin@test-site.net for more information.';

# Find all email addresses in the text
my @emails = $text =~ /($email_regex)/g;

# Print found emails
print "Found emails:\n";
foreach my $email (@emails) {
    print "$email\n";
}

# Save emails to a file
my $output_file = "found_emails_" . int(rand(10000)) . ".txt";
open(my $fh, '>', $output_file) or die "Could not open file '$output_file' $!";
foreach my $email (@emails) {
    print $fh "$email\n";
}
close($fh);

print "\nEmails saved to: $output_file\n";