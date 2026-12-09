package InventoryManagement;

use v5.40;

use List::Util qw(max);

sub create_inventory ($items) {
    my %inventory;
    ++$inventory{$_} foreach $items->@*;
    return \%inventory;
}

sub add_items ($inventory, $items) {
    my %inventory = $inventory->%*;
    ++$inventory{$_} foreach $items->@*;
    return \%inventory;
}

sub remove_items ($inventory, $items) {
    my %inventory = $inventory->%*;
    foreach my $item ($items->@*) {
        do {--$_ if $_ > 0} for $inventory{$item};
    }
    return \%inventory;
}

sub delete_item ($inventory, $item) {
    my %inventory = $inventory->%*;
    delete $inventory{$item};
    return \%inventory;
}

1;
