#!/bin/sh
# Moves a formula to a new version: puts the version into every `url` and
# the checksum of what is downloaded from there into the `sha256` after it.
#
#   scripts/bump.sh <formula> <version>
set -eu

formula=$1
new=$2
cd "$(dirname "$0")/.."
file="Formula/$formula.rb"
if [ ! -f "$file" ]; then
    echo "there is no $file" >&2
    exit 1
fi

old=$(sed -n 's/^ *url "\(.*\)".*/\1/p' "$file" | grep -oE '[0-9]+(\.[0-9]+)+' | head -n 1)
if [ -z "$old" ]; then
    echo "$file has no url with a version in it" >&2
    exit 1
fi
if [ "$old" = "$new" ]; then
    echo "$file is already at $new" >&2
    exit 0
fi
old_pattern=$(printf '%s' "$old" | sed 's/\./\\./g')

if command -v sha256sum > /dev/null; then
    checksum() { sha256sum "$1" | cut -d ' ' -f 1; }
else
    checksum() { shasum -a 256 "$1" | cut -d ' ' -f 1; }
fi

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
sum=
while IFS= read -r line || [ -n "$line" ]; do
    case $line in
        *'url "'*)
            line=$(printf '%s\n' "$line" | sed "s/$old_pattern/$new/g")
            url=$(printf '%s\n' "$line" | sed 's/.*url "\([^"]*\)".*/\1/')
            echo "fetching $url" >&2
            curl --fail --silent --show-error --location --output "$work/download" "$url"
            sum=$(checksum "$work/download")
            ;;
        *'sha256 "'*)
            if [ -z "$sum" ]; then
                echo "$file: a sha256 without a url before it" >&2
                exit 1
            fi
            line=$(printf '%s\n' "$line" | sed "s/sha256 \"[^\"]*\"/sha256 \"$sum\"/")
            sum=
            ;;
    esac
    printf '%s\n' "$line"
done < "$file" > "$work/formula"
cp "$work/formula" "$file"
echo "$file: $old -> $new" >&2
