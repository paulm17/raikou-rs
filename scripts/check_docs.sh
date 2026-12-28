#!/bin/sh
# Fails if docs/components no longer matches the code. Run it before every commit.
# usage: scripts/check_docs.sh            check the docs
#        scripts/check_docs.sh --links    print which widget files use which, read from the code
cd "$(dirname "$0")/.." || exit 2
exec perl - "$@" <<'PERL'
use strict;
use warnings;

my $widgets = 'crates/raikou-widgets';
my $docs = 'docs/components';
my $bad = 0;
sub fail { print STDERR "$_[0]\n"; $bad = 1 }
sub slurp { my ($path) = @_; open my $in, '<', $path or return undef; local $/; my $text = <$in>; return $text }

# What each widget file declares, and what it uses from the others.
my (%code, %owner, %options, %methods);
for my $path (sort glob "$widgets/*.blood") {
    next if $path =~ /(_tests|package)\.blood$/;
    my ($name) = $path =~ m{([^/]+)\.blood$};
    my $text = slurp($path);
    $text =~ s{"(?:[^"\\]|\\.)*"}{""}g;
    $text =~ s{//.*}{}g;
    # The names of an enum's cases aren't uses of the types that share them.
    $text =~ s{^((?:pub )?enum [^\n]*\{)([^\n]*\}$|\n.*?^\})}{my ($head, $cases) = ($1, $2); $cases =~ s/(^|,)(\s*)[A-Z]\w*/$1$2/gm; "$head$cases"}gmse;
    $code{$name} = $text;
    while ($text =~ /^(pub )?(fn|struct|enum|const|trait) ([A-Za-z_]\w*)(?:\.(\w+))?/gm) {
        my ($public, $kind, $id, $method) = ($1, $2, $3, $4);
        if (!defined $method) {
            $owner{$id} = $name;
            $options{$name}{$id} = 1 if $public && $kind eq 'fn';
        }
        elsif ($public) { $options{$name}{$method} = 1 }
        # An internal method can belong to a type from another file. Only names of several words are sure to be ours.
        elsif ($method =~ /_/) { $methods{$method}{$name} = "$id.$method" }
    }
}
my (%uses, %used_by, %names);
for my $user (keys %code) {
    for my $id (keys %owner) {
        my $file = $owner{$id};
        next if $file eq $user;
        my $hit = $id =~ /^[a-z]/
            ? $code{$user} =~ /(?<![\w.])(?<!fn )(?:raikou\.widgets\.)?\b$id(?:<[^()\n]*>)?\(/
            : $code{$user} =~ /(?<![\w.])(?:raikou\.widgets\.)?\b$id\b(?!:)/;
        next unless $hit;
        $uses{$user}{$file} = 1;
        $used_by{$file}{$user} = 1;
        $names{"$user\t$file"}{$id} = 1;
    }
    for my $method (keys %methods) {
        my @files = keys %{ $methods{$method} };
        next if @files != 1 || $files[0] eq $user || $code{$user} !~ /\w[)\]]?\.$method(?:<[^()\n]*>)?\(/;
        $uses{$user}{ $files[0] } = 1;
        $used_by{ $files[0] }{$user} = 1;
        $names{"$user\t$files[0]"}{ $methods{$method}{ $files[0] } } = 1;
    }
}
if (@ARGV && $ARGV[0] eq '--links') {
    print "$_\t", join(' ', sort keys %{ $names{$_} }), "\n" for sort keys %names;
    exit 0;
}

# The names linked to under a heading such as "Uses".
sub linked {
    my ($text, $heading) = @_;
    my ($part) = $text =~ /^## \Q$heading\E\n(.*?)(?=^## |\z)/ms;
    return undef unless defined $part;
    my %found;
    while ($part =~ m{^- \[[^\]]*\]\(([^)#]+)\)}gm) {
        my $to = $1;
        $to =~ s{/(?:develop|README)\.md$}{};
        $to =~ s{\.md$}{};
        $to =~ s{.*/}{};
        $found{$to} = 1;
    }
    return \%found;
}
sub compare {
    my ($where, $listed, $real) = @_;
    fail("$where: the code also has $_") for grep { !$listed->{$_} } sort keys %$real;
    fail("$where: $_ isn't in the code") for grep { !$real->{$_} } sort keys %$listed;
}

# Every widget file has its pages, and they say what the code says.
for my $name (sort keys %code) {
    my $shared = -e "$docs/_shared/$name.md";
    my $page = $shared ? "$docs/_shared/$name.md" : "$docs/$name/develop.md";
    my $text = slurp($page);
    if (!defined $text) { fail("$page is missing, for $widgets/$name.blood"); next }
    for my $list (['Uses', $uses{$name}], ['Used by', $used_by{$name}]) {
        my $listed = linked($text, $list->[0]);
        if (defined $listed) { compare("$page, $list->[0]", $listed, $list->[1] || {}) }
        else { fail("$page has no \"$list->[0]\" part") }
    }
    my $about = $shared ? $text : slurp("$docs/$name/README.md");
    for my $option (sort keys %{ $options{$name} || {} }) {
        fail(($shared ? $page : "$docs/$name/README.md") . " doesn't mention `$option`") if defined $about && $about !~ /\b\Q$option\E\b/;
    }
}

# Every folder has its three files. One without a widget file of its own links to the one it is part of.
my %folder;
for my $path (glob "$docs/*/") {
    my ($name) = $path =~ m{([^/]+)/$};
    next if $name eq '_shared';
    $folder{$name} = 1;
    for my $file ('README.md', 'develop.md', 'tbd.md') { fail("$docs/$name/$file is missing") unless -e "$docs/$name/$file" }
    next if $code{$name};
    my $listed = linked(slurp("$docs/$name/develop.md") // '', 'Part of') || {};
    fail("$docs/$name has no widget file, and no \"Part of\" naming one") unless grep { $code{$_} } keys %$listed;
}

# The map has a row for each folder and shared part, with the same links.
my $map = slurp("$docs/README.md") // '';
my %row;
while ($map =~ m{^\| \[[^\]]*\]\((?:_shared/)?(\w+)(?:/README)?\.md\) \| [^|]* \| ([^|]*) \| ([^|]*) \| ([^|]*) \|}gm) {
    $row{$1} = [$2, $3, $4];
}
for my $name (sort keys %folder, grep { !$folder{$_} } keys %code) {
    my $row = $row{$name};
    if (!$row) { fail("$docs/README.md has no row for $name"); next }
    next unless $code{$name};
    my @lists = map { my %set = map { $_ => 1 } $_ =~ /\w+/g; \%set } @{$row}[1, 2];
    compare("$docs/README.md, what $name uses", $lists[0], $uses{$name} || {});
    compare("$docs/README.md, what uses $name", $lists[1], $used_by{$name} || {});
    my $kind = $uses{$name} ? 'Knitted' : 'Standalone';
    fail("$docs/README.md: $name should be $kind") unless $row->[0] =~ /^\s*$kind/;
}

# Links open, and the files named in backticks exist.
my @pages = ('README.md', 'AGENTS.md', glob("docs/*.md"), glob("docs/*/*.md"), glob("docs/*/*/*.md"));
for my $page (@pages) {
    my $text = slurp($page) // '';
    my ($dir) = $page =~ m{^(.*/)[^/]+$};
    $dir //= '';
    while ($text =~ m{\]\(([^)\s#]+)(?:#[^)]*)?\)}g) {
        my $to = $1;
        fail("$page: the link to $to doesn't open") unless $to =~ /^https?:/ || -e "$dir$to";
    }
    next if $page =~ m{^docs/history/};
    while ($text =~ m{`((?:crates|examples|scripts|docs)/[\w./]+)`}g) {
        fail("$page: $1 doesn't exist") unless -e $1;
    }
}

print "docs match the code\n" unless $bad;
exit $bad;
PERL
